import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/facades/content_facade.dart';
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

  LessonsCubit(this._content, this._cache) : super(const .initial());

  Future<void> load(String courseId) async {
    emit(state.copyWith(loadStatus: .loading()));
    final result = await _content.lessons(courseId);
    result.fold(
      (e) => emit(state.copyWith(loadStatus: .fail(e))),
      (value) => emit(
        state.copyWith(
          loadStatus: .success(),
          lessons: value,
          scores: _scores(value),
        ),
      ),
    );
  }

  /// Call after returning from a lesson: its quiz may have a new result.
  void refreshScores() => emit(state.copyWith(scores: _scores(state.lessons)));

  Map<int, int> _scores(List<LessonModel> lessons) => {
    for (final l in lessons) l.id: ?_cache.lessonScore(l.id),
  };
}
