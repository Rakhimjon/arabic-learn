import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/facades/content_facade.dart';
import '../../domain/models/content/course_model.dart';
import '../../domain/models/content/lesson_model.dart';
import '../../domain/models/progress/progress.dart';
import '../../infrastructure/services/cache/app_cache.dart';
import '../var_status.dart';

part 'lessons_cubit.freezed.dart';
part 'lessons_state.dart';

@injectable
class LessonsCubit extends Cubit<LessonsState> {
  final ContentFacade _content;
  final AppCache _cache;

  late final StreamSubscription<void> _sub;

  /// A new quiz result, or a reset in Settings, updates the locks and stars.
  LessonsCubit(this._content, this._cache) : super(const .initial()) {
    _sub = _cache.progressChanges.listen(
      (_) => emit(state.copyWith(scores: _scores(state.lessons))),
    );
  }

  @override
  Future<void> close() {
    _sub.cancel();
    return super.close();
  }

  Future<void> load(String courseId) async {
    emit(state.copyWith(loadStatus: .loading()));
    final courses = await _content.courses();
    final course = courses
        .fold((_) => <CourseModel>[], (v) => v)
        .where((c) => c.id == courseId)
        .firstOrNull;
    final result = await _content.lessons(courseId);
    if (isClosed) return;
    result.fold(
      (e) => emit(state.copyWith(loadStatus: .fail(e))),
      (value) => emit(
        state.copyWith(
          loadStatus: .success(),
          course: course,
          lessons: value,
          scores: _scores(value),
        ),
      ),
    );
  }

  Map<int, int> _scores(List<LessonModel> lessons) => {
    for (final l in lessons) l.id: ?_cache.lessonScore(l.id),
  };
}
