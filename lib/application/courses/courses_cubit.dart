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

part 'courses_cubit.freezed.dart';
part 'courses_state.dart';

@injectable
class CoursesCubit extends Cubit<CoursesState> {
  final ContentFacade _content;
  final AppCache _cache;
  late final StreamSubscription<void> _sub;

  CoursesCubit(this._content, this._cache) : super(const .initial()) {
    _sub = _cache.progressChanges.listen((_) => _refresh());
  }

  @override
  Future<void> close() {
    _sub.cancel();
    return super.close();
  }

  Future<void> load() async {
    emit(state.copyWith(loadStatus: .loading()));
    final result = await _content.courses();
    if (isClosed) return;
    await result.fold((e) async => emit(state.copyWith(loadStatus: .fail(e))), (
      courses,
    ) async {
      emit(
        state.copyWith(
          courses: courses,
          total: {for (final c in courses) c.id: c.lessonCount},
        ),
      );
      await _refresh();
      if (!isClosed) emit(state.copyWith(loadStatus: .success()));
    });
  }

  Future<void> _refresh() async {
    final (id, course) = _next();
    final lesson = id == null
        ? null
        : (await _content.lesson(id)).fold((_) => null, (l) => l);
    if (isClosed) return;
    final now = DateTime.now();
    emit(
      state.copyWith(
        passed: {
          for (final c in state.courses)
            c.id: c.lessonIds
                .where((id) => Progress.passed(_cache.lessonScore(id)))
                .length,
        },
        next: lesson,
        nextCourse: course,
        streak: Progress.streak(_cache.activeDays, now),
        due: _cache.deck.where((c) => c.isDue(now)).length,
      ),
    );
  }

  /// The last opened lesson until it is passed, then the one after it.
  /// A new user gets the first lesson of the first course.
  (int?, CourseModel?) _next() {
    if (state.courses.isEmpty) return (null, null);
    final last = _cache.lastLessonId;
    for (final course in state.courses) {
      if (last == null || !course.hasLesson(last)) continue;
      if (!Progress.passed(_cache.lessonScore(last))) return (last, course);
      return course.hasLesson(last + 1) ? (last + 1, course) : (null, null);
    }
    final first = state.courses.first;
    return (first.firstId, first);
  }
}
