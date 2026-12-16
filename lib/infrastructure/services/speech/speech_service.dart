import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:injectable/injectable.dart';

/// Arabic text-to-speech on top of the platform engine:
/// AVSpeechSynthesizer on iOS, Android TTS, Web Speech API in the browser.
///
/// One instance for the whole app: flutter_tts sends callbacks to the most
/// recently created engine, so a second instance would steal them.
@singleton
class SpeechService {
  final _tts = FlutterTts();
  bool? _hasArabicVoice;

  /// Normal speed differs per platform: 0.5 on mobile, 1.0 on the web.
  double get _normalRate => kIsWeb ? 1.0 : 0.5;

  /// Finds an Arabic voice once. Browsers load voices asynchronously and
  /// return an empty list at first, so the web build asks a few times.
  Future<bool> prepare() async {
    if (_hasArabicVoice != null) return _hasArabicVoice!;
    await _tts.awaitSpeakCompletion(true);

    for (var attempt = 0; attempt < (kIsWeb ? 6 : 1); attempt++) {
      final voices = (await _tts.getVoices as List?) ?? const [];
      final arabic = voices
          .cast<Map>()
          .where((v) => '${v['locale']}'.toLowerCase().startsWith('ar'))
          .toList();
      if (arabic.isNotEmpty) {
        final voice = arabic.firstWhere(
          (v) => '${v['locale']}'.toLowerCase().replaceAll('_', '-') == 'ar-sa',
          orElse: () => arabic.first,
        );
        await _tts.setVoice({
          'name': '${voice['name']}',
          'locale': '${voice['locale']}',
        });
        return _hasArabicVoice = true;
      }
      if (kIsWeb) await Future.delayed(const Duration(milliseconds: 350));
    }

    // No voice listed: let the engine pick one by language, if it has any.
    await _tts.setLanguage('ar-SA');
    return _hasArabicVoice = await _tts.isLanguageAvailable('ar-SA') == true;
  }

  /// Speaks [text]. [speed] is relative: 1.0 = normal, 0.7 = slower.
  Future<void> speak(String text, {double speed = 1.0}) async {
    await prepare();
    await _tts.stop();
    await _tts.setSpeechRate(_normalRate * speed);
    await _tts.speak(text);
  }

  Future<void> stop() => _tts.stop();
}
