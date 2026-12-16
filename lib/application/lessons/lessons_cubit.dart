import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/facades/content_facade.dart';
import '../../domain/models/content/lesson_model.dart';
import '../var_status.dart';

part 'lessons_cubit.freezed.dart';
part 'lessons_state.dart';

@injectable
class LessonsCubit extends Cubit<LessonsState> {
  final ContentFacade _content;

  LessonsCubit(this._content) : super(const .initial());

  Future<void> load(String courseId) async {
    emit(state.copyWith(loadStatus: .loading()));
    final result = await _content.lessons(courseId);
    result.fold(
      (e) => emit(state.copyWith(loadStatus: .fail(e))),
      (value) => emit(state.copyWith(loadStatus: .success(), lessons: value)),
    );
  }
}
