//
//  minute_model.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 23.12.2026.
//
//  A one-minute listening text from assets/content/minutes.json.
//

import 'package:freezed_annotation/freezed_annotation.dart';

import 'lesson_model.dart';

part 'minute_model.freezed.dart';
part 'minute_model.g.dart';

@freezed
abstract class MinuteModel with _$MinuteModel {
  const MinuteModel._();

  const factory MinuteModel({
    /// 9001.. so its best score can be stored next to the lesson scores.
    required int id,

    /// 1 easiest, 3 hardest.
    required int level,
    required String title,
    required String topic,
    required String topicUz,

    /// One sentence each: spoken, highlighted and translated on its own.
    required List<ExampleModel> lines,
    required List<QuizQuestionModel> quiz,
  }) = _MinuteModel;

  factory MinuteModel.fromJson(Map<String, dynamic> json) =>
      _$MinuteModelFromJson(json);

  String topicIn(String lang) => lang == 'uz' ? topicUz : topic;
}
