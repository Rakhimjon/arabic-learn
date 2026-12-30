//
//  hear_yourself.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 29.12.2026.
//
//  Records the learner saying the line, then plays the model and the
//  recording one after the other. The recording never leaves the device, and
//  the next one replaces it.
//

import 'dart:async';

import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class HearYourself extends StatefulWidget {
  final String arabic;

  const HearYourself({super.key, required this.arabic});

  @override
  State<HearYourself> createState() => _HearYourselfState();
}

class _HearYourselfState extends State<HearYourself> {
  final _speech = di<SpeechService>();

  /// Longer than any line; stops a recording that was forgotten.
  static const _limit = Duration(seconds: 20);

  /// Created on the first tap: most lines are rated without a recording.
  AudioRecorder? _recorder;
  Timer? _timer;
  var _recording = false;

  /// The mic is being turned on or off: a second tap must wait.
  var _busy = false;

  /// File, or blob URL on the web; null before the first recording.
  String? _mine;
  String? _problem;

  Future<void> _toggle() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _problem = null;
    });
    try {
      await (_recording ? _stop() : _start());
    } catch (e) {
      debugPrint('record: $e');
      _recording = false;
      _problem = Words.micFailed.str;
      await _releaseSession();
    }
    _speech.micOn = _recording;
    _busy = false;
    if (mounted) setState(() {});
  }

  Future<void> _start() async {
    // The mic must not hear the app's own voice.
    _speech.micOn = true;
    await _speech.stop();
    if (!mounted) return;
    final recorder = _recorder ??= AudioRecorder();
    if (!await recorder.hasPermission()) {
      _problem = Words.micUnavailable.str;
      return;
    }
    final path = kIsWeb
        ? ''
        : '${(await getTemporaryDirectory()).path}/hear_yourself.wav';
    // The page was left while the system asked for the mic.
    if (!mounted) return;
    await recorder.start(
      // WAV plays everywhere, browsers included. 48 kHz is what iPhones use:
      // another rate would stay set and stop the speech recognizer.
      const RecordConfig(encoder: .wav, sampleRate: 48000, numChannels: 1),
      path: path,
    );
    if (!mounted) return _close();
    _recording = true;
    _timer = Timer(_limit, _toggle);
  }

  Future<void> _stop() async {
    _timer?.cancel();
    _recording = false;
    _mine = await _recorder!.stop();
    await _releaseSession();
    _speech.micOn = false;
    if (mounted) unawaited(_compare());
  }

  /// iOS stays in recording mode, where headphones sound like a phone call:
  /// back to the mode SpeechService uses.
  Future<void> _releaseSession() async => _recorder?.ios
      ?.setAudioSessionCategory(category: .playback, options: [.duckOthers]);

  Future<void> _compare() async {
    final mine = _mine;
    if (mine == null) return;
    try {
      await _speech.compare(widget.arabic, mine);
    } catch (e) {
      debugPrint('compare: $e');
      if (mounted) setState(() => _problem = Words.micFailed.str);
    }
  }

  Future<void> _close() async {
    final recorder = _recorder;
    if (recorder == null) return;
    if (await recorder.isRecording()) {
      await recorder.cancel();
      await _releaseSession();
    }
    await recorder.dispose();
  }

  @override
  void dispose() {
    _timer?.cancel();
    if (_recording) _speech.micOn = false;
    // While the mic is turned on, _start sees the page is gone and closes it.
    if (!_busy) unawaited(_close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final color = _recording ? c.error : c.primary;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        CupertinoButton(
          color: color.withValues(alpha: 0.14),
          onPressed: _busy ? null : _toggle,
          child: Row(
            mainAxisAlignment: .center,
            spacing: 8,
            children: [
              Icon(
                _recording ? CupertinoIcons.stop_fill : CupertinoIcons.mic_fill,
                color: color,
                size: 20,
              ),
              Flexible(
                child: Text(
                  _recording
                      ? Words.recordStop.str
                      : _mine == null
                      ? Words.recordMe.str
                      : Words.recordAgain.str,
                  style: TextStyle(color: color),
                ),
              ),
            ],
          ),
        ),
        if (_mine != null && !_recording)
          CupertinoButton(
            onPressed: _busy ? null : _compare,
            child: Text(Words.hearBoth.str),
          ),
        const SizedBox(height: 6),
        Text(
          _problem ??
              (_recording ? Words.recordHintSay.str : Words.recordHint.str),
          textAlign: .center,
          style: context.textStyles.secondary.copyWith(fontSize: 13),
        ),
      ],
    );
  }
}
