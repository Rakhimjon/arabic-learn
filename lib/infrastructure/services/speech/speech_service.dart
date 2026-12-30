import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:injectable/injectable.dart';
import 'package:just_audio/just_audio.dart';

import '../cache/app_cache.dart';

/// One Arabic voice the device offers.
class ArabicVoice {
  final String name;
  final String locale;

  /// iOS identifier; empty on Android and the web.
  final String id;
  final String quality;

  /// Higher is better: premium/very high > enhanced/high > standard.
  final int score;

  const ArabicVoice({
    required this.name,
    required this.locale,
    required this.id,
    required this.quality,
    required this.score,
  });

  /// Saved in settings: iOS identifier, else name.
  String get key => id.isNotEmpty ? id : name;

  factory ArabicVoice.fromMap(Map v) {
    final name = '${v['name']}';
    final quality = '${v['quality'] ?? ''}'.toLowerCase();
    var score = switch (quality) {
      'premium' || 'very high' => 3,
      'enhanced' || 'high' => 2,
      _ => 1,
    };
    // Browsers give no quality; their cloud voices sound far better.
    if (kIsWeb &&
        RegExp('google|natural|online', caseSensitive: false).hasMatch(name)) {
      score = 3;
    }
    // Android voices that need the internet may fail offline.
    if ('${v['network_required']}' == '1') score -= 1;
    return ArabicVoice(
      name: name,
      locale: '${v['locale']}',
      id: '${v['identifier'] ?? ''}',
      quality: quality,
      score: score,
    );
  }
}

/// Speaks Arabic: a ready recording from assets/audio when the text has one,
/// else text-to-speech of the platform (AVSpeechSynthesizer on iOS, Android
/// TTS, Web Speech API in the browser) with the voice chosen in Settings, or
/// the best quality Arabic voice.
///
/// One instance for the whole app: flutter_tts sends callbacks to the most
/// recently created engine, so a second instance would steal them.
@singleton
class SpeechService {
  /// Learners hear words a little slower than normal speech by default.
  static const defaultSpeed = 0.85;
  static const minSpeed = 0.5;
  static const maxSpeed = 1.2;

  final AppCache _cache;
  final _tts = FlutterTts();

  /// [prepare] already sets the iOS audio session for both players.
  late final _player = AudioPlayer(handleAudioSessionActivation: false);

  /// Arabic text to file name in assets/audio.
  late final Future<Map<String, String>> _recordings = rootBundle
      .loadString('assets/audio/index.json')
      .then((json) => (jsonDecode(json) as Map).cast());

  var _webLoad = Future<void>.value();
  var _webPlaylist = false;

  /// Grows with every [speak] and [stop], so an older one knows it is over.
  var _run = 0;

  /// Completed by [stop]: iOS and browsers never answer a cut off speak.
  var _stopped = Completer<void>();
  var _ready = false;

  /// A mic is on: [speak] stays silent, or the app's own words are taken for
  /// the learner's. Set before [stop], and always cleared with the mic.
  var micOn = false;
  var _waitedForVoices = false;
  List<ArabicVoice>? _voices;

  SpeechService(this._cache);

  /// Normal speed differs per platform: 0.5 on mobile, 1.0 on the web.
  double get _normalRate => kIsWeb ? 1.0 : 0.5;

  double get speed => _cache.speechSpeed ?? defaultSpeed;

  Future<void> setSpeed(double value) => _cache.setSpeechSpeed(value);

  /// Arabic voices, best first. Browsers load voices asynchronously and
  /// return an empty list at first, so the web build asks a few times.
  /// An empty result is not kept: voices can still arrive later.
  Future<List<ArabicVoice>> arabicVoices() async {
    if (_voices != null) return _voices!;
    final attempts = kIsWeb && !_waitedForVoices ? 6 : 1;
    for (var attempt = 0; attempt < attempts; attempt++) {
      final all = (await _tts.getVoices as List?) ?? const [];
      final arabic = [
        for (final v in all.cast<Map>())
          if ('${v['locale']}'.toLowerCase().startsWith('ar'))
            ArabicVoice.fromMap(v),
      ]..sort((a, b) => b.score.compareTo(a.score));
      if (arabic.isNotEmpty) return _voices = arabic;
      if (attempt < attempts - 1) {
        await Future.delayed(const Duration(milliseconds: 350));
      }
    }
    _waitedForVoices = true;
    return const [];
  }

  /// The voice in use: the saved one if the device still has it, else the best.
  Future<ArabicVoice?> currentVoice() async {
    final voices = await arabicVoices();
    if (voices.isEmpty) return null;
    final saved = _cache.voice;
    return voices.where((v) => v.key == saved).firstOrNull ?? voices.first;
  }

  Future<void> selectVoice(ArabicVoice voice) async {
    await _cache.setVoice(voice.key);
    await _apply(voice);
  }

  /// Call before [speak]. Returns false when [text] has no recording and the
  /// device has no Arabic voice.
  Future<bool> prepare([String? text]) async =>
      await _prepareVoice() || (await _recordings).containsKey(text);

  /// Sets up the engine once. Returns false when no Arabic voice exists;
  /// the next call then looks again.
  Future<bool> _prepareVoice() async {
    if (_ready) return true;
    await _tts.awaitSpeakCompletion(true);
    if (defaultTargetPlatform == TargetPlatform.iOS && !kIsWeb) {
      // Play even with the silent switch on: the learner tapped to hear it.
      await _tts.setSharedInstance(true);
      await _tts.setIosAudioCategory(
        IosTextToSpeechAudioCategory.playback,
        const [IosTextToSpeechAudioCategoryOptions.duckOthers],
        IosTextToSpeechAudioMode.spokenAudio,
      );
    }
    final voice = await currentVoice();
    if (voice != null) {
      await _apply(voice);
      return _ready = true;
    }
    // No voice listed: let the engine pick one by language, if it has any.
    await _tts.setLanguage('ar-SA');
    return _ready = await _tts.isLanguageAvailable('ar-SA') == true;
  }

  Future<void> _apply(ArabicVoice voice) => _tts.setVoice({
    'name': voice.name,
    'locale': voice.locale,
    if (voice.id.isNotEmpty) 'identifier': voice.id,
  });

  /// Speaks [text] at the speed from Settings; [slower] for a second listen.
  /// Completes when the speech ends or is stopped.
  Future<void> speak(String text, {bool slower = false}) async {
    if (micOn) return;
    // Take the turn before any wait: a slow engine must not let an older word
    // play over the one tapped after it.
    final run = ++_run;
    await _prepareVoice();
    if (run != _run) return;
    await _silence();
    final recording = (await _recordings)[text];
    if (run != _run) return;
    if (recording != null) {
      try {
        await _load(AudioSource.asset('assets/audio/$recording.m4a'), run);
        if (run != _run) return;
        // Recordings are slow enough for learners: the default is as recorded.
        await _player.setSpeed(speed / defaultSpeed * (slower ? 0.7 : 1));
        if (run != _run) return;
        await _player.play();
        return;
      } catch (_) {
        // Interrupted by a newer speak, or a broken file: use the voice.
        if (run != _run) return;
      }
    }
    // Browsers report the stop a moment later; until then flutter_tts drops
    // a new speak() without a word.
    if (kIsWeb) await Future.delayed(const Duration(milliseconds: 80));
    await _tts.setSpeechRate(_normalRate * speed * (slower ? 0.7 : 1));
    if (run != _run) return;
    await Future.any([_tts.speak(text), _stopped.future]);
  }

  /// Speaks [text], then plays the learner's own [recording] of it: a file, or
  /// a blob URL on the web. Anything played meanwhile ends it.
  Future<void> compare(String text, String recording) async {
    final model = speak(text);
    final run = _run;
    await model;
    if (run != _run) return;
    // The player still counts as playing after the model has ended.
    await _silence();
    if (run != _run) return;
    try {
      await _load(
        AudioSource.uri(kIsWeb ? Uri.parse(recording) : Uri.file(recording)),
        run,
      );
      if (run != _run) return;
      await _player.setSpeed(1);
      if (run != _run) return;
      await _player.play();
    } catch (_) {
      // Interrupted by a newer speak, or a broken recording.
      if (run == _run) rethrow;
    }
  }

  Future<void> _load(AudioSource source, int run) =>
      kIsWeb ? _loadOnWeb(source, run) : _player.setAudioSource(source);

  /// just_audio_web 0.4.16 keeps the first playlist it loaded and plays it for
  /// every later source, so later files are swapped inside that playlist.
  /// A new player would work too, but Safari may block one that no tap started.
  /// One load at a time: two at once would mix their files.
  Future<void> _loadOnWeb(AudioSource source, int run) {
    final load = _webLoad
        .then((_) async {
          if (run != _run) return;
          if (!_webPlaylist) {
            _webPlaylist = true;
            await _player.setAudioSource(source);
          } else {
            await _player.clearAudioSources();
            await _player.addAudioSource(source);
          }
        })
        .timeout(const Duration(seconds: 5));
    _webLoad = load.catchError((_) {});
    return load;
  }

  Future<void> stop() {
    _run++;
    return _silence();
  }

  Future<void> _silence() async {
    _stopped.complete();
    _stopped = Completer();
    await _player.pause();
    await _tts.stop();
  }
}
