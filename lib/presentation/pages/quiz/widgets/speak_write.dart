//
//  speak_write.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 18.12.2026.
//
//  Speaking and writing exercises. Speak: the device recognizer listens in
//  Arabic and the cubit scores the words heard. Write: trace the faded word
//  on screen, or write it in a notebook from memory, then compare.
//

import 'package:arabic_learn/application/quiz/quiz_cubit.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../../../widgets/arabic_text.dart';
import '../../../widgets/listen_button.dart';

/// Right when at least this share of the words was heard.
const passMatch = 0.8;

/// Mic button: listens in Arabic, then reports how much of [target] was
/// heard (0 to 1). Used by practice and by the Speak tab.
class Speaker extends StatefulWidget {
  final String target;
  final bool done;
  final void Function(double match) onHeard;

  /// Shown as "Can't speak now" when given.
  final VoidCallback? onSkip;

  const Speaker({
    super.key,
    required this.target,
    required this.onHeard,
    this.done = false,
    this.onSkip,
  });

  @override
  State<Speaker> createState() => _SpeakerState();
}

class _SpeakerState extends State<Speaker> {
  final _stt = SpeechToText();
  var _heard = '';
  var _scored = false;

  /// The last try ended with nothing heard, or the mic did not start.
  var _failed = false;
  bool? _available;
  String? _locale;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    var ok = false;
    try {
      ok = await _stt.initialize();
      if (ok) {
        final locales = await _stt.locales();
        _locale = locales
            .where((l) => l.localeId.toLowerCase().startsWith('ar'))
            .firstOrNull
            ?.localeId;
      }
    } catch (e) {
      debugPrint('speech_to_text: $e');
      ok = false;
    }
    if (mounted) setState(() => _available = ok);
  }

  void _onStatus(String status) {
    if (status == SpeechToText.doneStatus) _finish();
    if (mounted) setState(() {});
  }

  void _onError() {
    _failed = _heard.isEmpty;
    _finish();
  }

  /// Scores once, when the recognizer stops with something heard.
  void _finish() {
    if (!mounted || widget.done || _scored || _heard.isEmpty) {
      if (mounted) setState(() {});
      return;
    }
    _scored = true;
    widget.onHeard(speechMatch(widget.target, _heard));
  }

  Future<void> _listen() async {
    if (_stt.isListening) return _stt.stop();
    // The mic must not hear the app's own voice.
    await di<SpeechService>().stop();
    if (!mounted) return;
    // The whole app shares one recognizer, and its initialize() keeps only
    // the first callbacks: take them over on every listen.
    _stt
      ..statusListener = _onStatus
      ..errorListener = (_) => _onError();
    setState(() {
      _heard = '';
      _scored = false;
      _failed = false;
    });
    try {
      await _stt.listen(
        listenOptions: SpeechListenOptions(
          localeId: _locale ?? 'ar-SA',
          listenFor: const Duration(seconds: 10),
          pauseFor: const Duration(seconds: 3),
        ),
        onResult: (r) {
          if (!mounted) return;
          setState(() => _heard = r.recognizedWords);
          if (r.finalResult) _finish();
        },
      );
    } catch (e) {
      debugPrint('speech_to_text: $e');
      _onError();
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _stt.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final listening = _stt.isListening;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        if (_available == false && !widget.done)
          Text(
            Words.micUnavailable.str,
            textAlign: .center,
            style: context.textStyles.secondary,
          )
        else if (!widget.done) ...[
          Center(
            child: CupertinoButton(
              onPressed: _available == true ? _listen : null,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: listening ? 96 : 80,
                height: listening ? 96 : 80,
                decoration: BoxDecoration(
                  color: (listening ? c.error : c.primary).withValues(
                    alpha: 0.15,
                  ),
                  shape: .circle,
                ),
                child: Icon(
                  listening
                      ? CupertinoIcons.stop_fill
                      : CupertinoIcons.mic_fill,
                  size: 40,
                  color: listening ? c.error : c.primary,
                ),
              ),
            ),
          ),
          Text(
            listening
                ? Words.listening.str
                : _failed
                ? Words.micFailed.str
                : Words.tapToSpeak.str,
            textAlign: .center,
            style: context.textStyles.secondary,
          ),
        ],
        if (_heard.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(
            Words.youSaid.str,
            textAlign: .center,
            style: context.textStyles.secondary,
          ),
          ArabicText(_heard, size: 26),
        ],
        if (!widget.done && widget.onSkip != null)
          CupertinoButton(
            onPressed: widget.onSkip,
            child: Text(Words.cantSpeak.str),
          ),
      ],
    );
  }
}

class Writer extends StatefulWidget {
  final Exercise exercise;
  final bool done;

  const Writer({super.key, required this.exercise, required this.done});

  @override
  State<Writer> createState() => _WriterState();
}

class _WriterState extends State<Writer> {
  final List<List<Offset>> _strokes = [];
  var _notebook = false;
  var _revealed = false;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final arabic = widget.exercise.arabic!;
    final cubit = context.read<QuizCubit>();
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        CupertinoSlidingSegmentedControl<bool>(
          groupValue: _notebook,
          onValueChanged: (v) => setState(() {
            _notebook = v ?? false;
            _revealed = false;
          }),
          children: {
            false: Text(Words.onScreen.str),
            true: Text(Words.inNotebook.str),
          },
        ),
        const SizedBox(height: 12),
        Text(
          _notebook ? Words.notebookHint.str : Words.traceHint.str,
          textAlign: .center,
          style: context.textStyles.secondary,
        ),
        Center(child: ListenButton(arabic: arabic)),
        if (!_notebook)
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: .circular(12),
              border: Border.all(color: c.border),
            ),
            clipBehavior: .antiAlias,
            child: GestureDetector(
              onPanStart: (d) =>
                  setState(() => _strokes.add([d.localPosition])),
              onPanUpdate: (d) =>
                  setState(() => _strokes.last.add(d.localPosition)),
              child: CustomPaint(
                foregroundPainter: _Ink(_strokes, c.textPrimary),
                child: Center(
                  // Faded guide to trace over.
                  child: Opacity(
                    opacity: 0.18,
                    child: ArabicText(arabic, size: 72),
                  ),
                ),
              ),
            ),
          ),
        if (!_notebook)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: CupertinoButton(
              onPressed: () => setState(_strokes.clear),
              child: Text(Words.clear.str),
            ),
          ),
        if (_revealed || widget.done) ...[
          const SizedBox(height: 8),
          Center(child: ArabicText(arabic, size: 48)),
        ],
        const SizedBox(height: 12),
        if (!widget.done)
          if (!_revealed)
            CupertinoButton.filled(
              onPressed: () => setState(() => _revealed = true),
              child: Text(Words.compare.str),
            )
          else
            Row(
              children: [
                Expanded(
                  child: CupertinoButton(
                    color: c.error.withValues(alpha: 0.14),
                    onPressed: () => cubit.mark(false),
                    child: Text(
                      Words.wroteWrong.str,
                      style: TextStyle(color: c.error),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CupertinoButton(
                    color: c.success.withValues(alpha: 0.14),
                    onPressed: () => cubit.mark(true),
                    child: Text(
                      Words.wroteRight.str,
                      style: TextStyle(color: c.success),
                    ),
                  ),
                ),
              ],
            ),
      ],
    );
  }
}

class _Ink extends CustomPainter {
  final List<List<Offset>> strokes;
  final Color color;

  _Ink(this.strokes, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 5
      ..strokeCap = .round
      ..strokeJoin = .round
      ..style = .stroke;
    for (final s in strokes) {
      if (s.length == 1) {
        canvas.drawCircle(s.first, 2.5, paint..style = .fill);
        paint.style = .stroke;
        continue;
      }
      canvas.drawPath(Path()..addPolygon(s, false), paint);
    }
  }

  // Strokes change in place: always repaint.
  @override
  bool shouldRepaint(_Ink old) => true;
}
