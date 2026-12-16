import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/facades/content_facade.dart';
import '../../domain/models/content/course_model.dart';
import '../var_status.dart';

part 'courses_cubit.freezed.dart';
part 'courses_state.dart';

@injectable
class CoursesCubit extends Cubit<CoursesState> {
  final ContentFacade _content;

  CoursesCubit(this._content) : super(const .initial());

  Future<void> load() async {
    emit(state.copyWith(loadStatus: .loading()));
    final result = await _content.courses();
    result.fold(
      (e) => emit(state.copyWith(loadStatus: .fail(e))),
      (value) => emit(state.copyWith(loadStatus: .success(), courses: value)),
    );
  }
}
