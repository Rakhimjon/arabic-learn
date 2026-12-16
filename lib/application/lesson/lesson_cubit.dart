import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/facades/content_facade.dart';
import '../../domain/models/content/lesson_model.dart';
import '../var_status.dart';

part 'lesson_cubit.freezed.dart';
part 'lesson_state.dart';

@injectable
class LessonCubit extends Cubit<LessonState> {
  final ContentFacade _content;

  LessonCubit(this._content) : super(const .initial());

  Future<void> load(int lessonId) async {
    emit(state.copyWith(loadStatus: .loading()));
    final result = await _content.lesson(lessonId);
    result.fold(
      (e) => emit(state.copyWith(loadStatus: .fail(e))),
      (value) => emit(state.copyWith(loadStatus: .success(), lesson: value)),
    );
  }
}
