import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/facades/content_facade.dart';
import '../../domain/models/content/course_model.dart';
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

  /// Lesson ids by course, to count passed lessons without reloading files.
  final _lessonIds = <String, List<int>>{};

  CoursesCubit(this._content, this._cache) : super(const .initial()) {
    _sub = _cache.progressChanges.listen(
      (_) => emit(state.copyWith(passed: _passed())),
    );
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
        _lessonIds[c.id] = lessons.fold(
          (_) => const [],
          (l) => [for (final x in l) x.id],
        );
      }
      emit(
        state.copyWith(
          loadStatus: .success(),
          courses: courses,
          total: {for (final e in _lessonIds.entries) e.key: e.value.length},
          passed: _passed(),
        ),
      );
    });
  }

  Map<String, int> _passed() => {
    for (final e in _lessonIds.entries)
      e.key: e.value
          .where((id) => Progress.passed(_cache.lessonScore(id)))
          .length,
  };
}
