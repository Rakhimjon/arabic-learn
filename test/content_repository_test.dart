//
//  content_repository_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Checks that bundled lessons are matched to their YouTube videos.
//

import 'package:arabic_learn/infrastructure/repositories/content_repository.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final repo = ContentRepository.withBundle(rootBundle);

  test('lesson 1 has its video, lesson 1001 has none', () async {
    final first = (await repo.video(1)).getOrElse(() => null);
    expect(first?.youtubeId, '8znWzFVssac');
    expect((await repo.video(1001)).getOrElse(() => null), isNull);
  });
}
