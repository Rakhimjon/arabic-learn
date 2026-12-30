import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart';
import 'package:flutter/cupertino.dart';

class ListenButton extends StatelessWidget {
  final String arabic;
  final double size;

  const ListenButton({super.key, required this.arabic, this.size = 24});

  @override
  // Tap: normal speed. Press and hold: slower, to catch every sound.
  Widget build(BuildContext context) => GestureDetector(
    onLongPress: () => _listen(context, slower: true),
    child: CupertinoButton(
      padding: const .all(8),
      minimumSize: const Size.square(44),
      onPressed: () => _listen(context),
      // The label goes on the icon: around the button it would be a separate
      // element, and the part that reacts to a tap would have no name.
      child: Icon(
        CupertinoIcons.speaker_2_fill,
        size: size,
        semanticLabel: '${Words.listen.str}: $arabic',
      ),
    ),
  );

  Future<void> _listen(BuildContext context, {bool slower = false}) async {
    final speech = di<SpeechService>();
    if (await speech.prepare(arabic)) {
      await speech.speak(arabic, slower: slower);
      return;
    }
    if (context.mounted) await showNoArabicVoice(context);
  }
}

/// Tells the user how to get an Arabic voice when the device has none.
Future<void> showNoArabicVoice(BuildContext context) =>
    showCupertinoDialog<void>(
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
