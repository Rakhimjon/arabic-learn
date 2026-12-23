//
//  book_pages_model.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 23.12.2026.
//
//  Where a lesson is in the printed book, from assets/content/book_pages.json.
//

import 'package:freezed_annotation/freezed_annotation.dart';

part 'book_pages_model.freezed.dart';
part 'book_pages_model.g.dart';

@freezed
abstract class BookPagesModel with _$BookPagesModel {
  const BookPagesModel._();

  /// [text], [key] and [answers] are the first and last page, both included;
  /// empty when the book has no such part for the lesson.
  const factory BookPagesModel({
    /// Same id as LessonModel.id.
    @JsonKey(name: 'lessonID') required int lessonId,

    /// Folder in assets/books.
    required String book,
    @Default([]) List<int> text,
    @Default([]) List<int> key,
    @Default([]) List<int> answers,
  }) = _BookPagesModel;

  factory BookPagesModel.fromJson(Map<String, dynamic> json) =>
      _$BookPagesModelFromJson(json);

  /// Image files of one part, in reading order.
  List<String> images(List<int> part) => [
    if (part.isNotEmpty)
      for (var p = part.first; p <= part.last; p++)
        'assets/books/$book/${'$p'.padLeft(3, '0')}.webp',
  ];
}
