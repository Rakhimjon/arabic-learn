import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart';
import 'package:flutter/cupertino.dart';

class ListenButton extends StatelessWidget {
  final String arabic;
  final double size;

  const ListenButton({super.key, required this.arabic, this.size = 24});

  @override
  Widget build(BuildContext context) => Semantics(
    label: Words.listen.str,
    button: true,
    child: CupertinoButton(
      padding: const .all(8),
      minimumSize: const Size.square(44),
      onPressed: () => _listen(context),
      child: Icon(CupertinoIcons.speaker_2_fill, size: size),
    ),
  );

  Future<void> _listen(BuildContext context) async {
    final speech = di<SpeechService>();
    if (await speech.prepare()) {
      await speech.speak(arabic);
      return;
    }
    if (!context.mounted) return;
    await showCupertinoDialog<void>(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        content: Text(Words.noArabicVoice.str),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
