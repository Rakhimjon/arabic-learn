//
//  tutor_service.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  On-device Arabic tutor: Gemma 4 E2B through flutter_gemma.
//  Downloaded once from Hugging Face (Apache 2.0, not gated), then offline.
//

import 'package:flutter/foundation.dart';
import 'package:flutter_gemma/flutter_gemma.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class TutorService {
  static const _repo =
      'https://huggingface.co/litert-community/gemma-4-E2B-it-litert-lm/resolve/main';

  /// The web needs its own GPU build; mobile runs the LiteRT-LM file.
  static const _file = kIsWeb
      ? 'gemma-4-E2B-it-web.task'
      : 'gemma-4-E2B-it.litertlm';

  /// Shown before download.
  static const sizeGb = kIsWeb ? 2.0 : 2.5;

  InferenceChat? _chat;

  /// The 2 GB web model does not fit the Cache API quota: stream it into OPFS.
  static Future<void> _init() => FlutterGemma.initialize(
    webStorageMode: WebStorageMode.streaming,
  );

  Future<bool> isInstalled() async {
    await _init();
    return FlutterGemma.isModelInstalled(_file);
  }

  Future<void> download(void Function(int percent) onProgress) async {
    await _init();
    await FlutterGemma.installModel(
      modelType: ModelType.gemmaIt,
    ).fromNetwork('$_repo/$_file').withProgress(onProgress).install();
  }

  /// Loads the model and starts a fresh conversation.
  Future<void> start(String instructions) async {
    await _chat?.close();
    if (!FlutterGemma.hasActiveModel()) {
      await FlutterGemma.installModel(
        modelType: ModelType.gemmaIt,
      ).fromNetwork('$_repo/$_file').install();
    }
    final model = await FlutterGemma.getActiveModel(
      maxTokens: 2048,
      preferredBackend: kIsWeb ? PreferredBackend.gpu : null,
    );
    _chat = await model.createChat(
      temperature: 0.6,
      topK: 40,
      systemInstruction: instructions,
    );
  }

  /// Streams the answer as text chunks.
  Stream<String> ask(String question) async* {
    final chat = _chat;
    if (chat == null) throw StateError('Tutor not started');
    await chat.addQueryChunk(Message.text(text: question, isUser: true));
    await for (final r in chat.generateChatResponseAsync()) {
      if (r is TextResponse) yield r.token;
    }
  }

  Future<void> stop() async => _chat?.stopGeneration();
}
