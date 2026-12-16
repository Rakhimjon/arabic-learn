import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart';
import 'package:flutter/material.dart';

class ListenButton extends StatelessWidget {
  final String arabic;

  const ListenButton({super.key, required this.arabic});

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: Words.listen.str,
    icon: const Icon(Icons.volume_up_outlined),
    onPressed: () => _listen(context),
  );

  Future<void> _listen(BuildContext context) async {
    final speech = di<SpeechService>();
    final messenger = ScaffoldMessenger.of(context);
    if (!await speech.prepare()) {
      messenger.showSnackBar(SnackBar(content: Text(Words.noArabicVoice.str)));
      return;
    }
    await speech.speak(arabic);
  }
}
