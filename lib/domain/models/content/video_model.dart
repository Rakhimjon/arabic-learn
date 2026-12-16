//
//  video_model.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  A YouTube lesson from assets/content/videos.json.
//

import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_model.freezed.dart';
part 'video_model.g.dart';

@freezed
abstract class VideoModel with _$VideoModel {
  const VideoModel._();

  const factory VideoModel({
    /// Same id as [LessonModel.id].
    @JsonKey(name: 'lessonID') required int lessonId,
    @JsonKey(name: 'youtubeID') required String youtubeId,
    required String title,
    required String teacher,
  }) = _VideoModel;

  factory VideoModel.fromJson(Map<String, dynamic> json) =>
      _$VideoModelFromJson(json);

  Uri get watchUrl => Uri.parse('https://www.youtube.com/watch?v=$youtubeId');

  String get thumbnailUrl =>
      'https://img.youtube.com/vi/$youtubeId/hqdefault.jpg';
}
