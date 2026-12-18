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

  /// Lessons by course, to count passed lessons without reloading files.
  final _lessons = <String, List<LessonModel>>{};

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
    await result.fold((e) async => emit(state.copyWith(loadStatus: .fail(e))), (
      courses,
    ) async {
      for (final c in courses) {
        final lessons = await _content.lessons(c.id);
        _lessons[c.id] = lessons.fold((_) => const [], (l) => l);
      }
      emit(
        state.copyWith(
          loadStatus: .success(),
          courses: courses,
          total: {for (final e in _lessons.entries) e.key: e.value.length},
        ),
      );
      _refresh();
    });
  }

  void _refresh() {
    final now = DateTime.now();
    final (lesson, course) = _next();
    emit(
      state.copyWith(
        passed: {
          for (final e in _lessons.entries)
            e.key: e.value
                .where((l) => Progress.passed(_cache.lessonScore(l.id)))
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
  (LessonModel?, CourseModel?) _next() {
    if (state.courses.isEmpty) return (null, null);
    final last = _cache.lastLessonId;
    for (final course in state.courses) {
      final lessons = _lessons[course.id] ?? const [];
      final i = lessons.indexWhere((l) => l.id == last);
      if (i < 0) continue;
      if (!Progress.passed(_cache.lessonScore(last!))) {
        return (lessons[i], course);
      }
      return i + 1 < lessons.length ? (lessons[i + 1], course) : (null, null);
    }
    final first = state.courses.first;
    final lessons = _lessons[first.id] ?? const [];
    return lessons.isEmpty ? (null, null) : (lessons.first, first);
  }
}
