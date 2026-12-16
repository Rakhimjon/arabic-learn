import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart';
import 'package:flutter/material.dart';

/// Temporary spike: proves Arabic TTS works on every platform before the
/// lesson screens are built on top of it.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const _sample = 'مَرْحَبًا، كَيْفَ حَالُكَ؟';

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(Words.appTitle.str)),
    body: Center(
      child: Column(
        mainAxisSize: .min,
        children: [
          const Text(
            _sample,
            textDirection: .rtl,
            style: TextStyle(fontSize: 32),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () => _listen(context),
            icon: const Icon(Icons.volume_up),
            label: Text(Words.listen.str),
          ),
        ],
      ),
    ),
  );

  Future<void> _listen(BuildContext context) async {
    final speech = di<SpeechService>();
    final messenger = ScaffoldMessenger.of(context);
    if (!await speech.prepare()) {
      messenger.showSnackBar(SnackBar(content: Text(Words.noArabicVoice.str)));
      return;
    }
    await speech.speak(_sample);
  }
}
