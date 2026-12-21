// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuizState {

 VarStatus get loadStatus; LessonModel? get lesson;/// Arabic-only listening practice instead of the lesson quiz.
 bool get listening; List<Exercise> get questions; int get index;/// Option chosen for the current question; null until the user answers.
/// For build, speak and write: 0 = right, 1 = wrong.
 int? get picked;/// Tile indexes placed so far (build questions).
 List<int> get built; int get correct;/// Words answered wrong; they go back into today's review.
 Set<String> get missed;
/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizStateCopyWith<QuizState> get copyWith => _$QuizStateCopyWithImpl<QuizState>(this as QuizState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.lesson, lesson) || other.lesson == lesson)&&(identical(other.listening, listening) || other.listening == listening)&&const DeepCollectionEquality().equals(other.questions, questions)&&(identical(other.index, index) || other.index == index)&&(identical(other.picked, picked) || other.picked == picked)&&const DeepCollectionEquality().equals(other.built, built)&&(identical(other.correct, correct) || other.correct == correct)&&const DeepCollectionEquality().equals(other.missed, missed));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,lesson,listening,const DeepCollectionEquality().hash(questions),index,picked,const DeepCollectionEquality().hash(built),correct,const DeepCollectionEquality().hash(missed));

@override
String toString() {
  return 'QuizState(loadStatus: $loadStatus, lesson: $lesson, listening: $listening, questions: $questions, index: $index, picked: $picked, built: $built, correct: $correct, missed: $missed)';
}


}

/// @nodoc
abstract mixin class $QuizStateCopyWith<$Res>  {
  factory $QuizStateCopyWith(QuizState value, $Res Function(QuizState) _then) = _$QuizStateCopyWithImpl;
@useResult
$Res call({
 VarStatus loadStatus, LessonModel? lesson, bool listening, List<Exercise> questions, int index, int? picked, List<int> built, int correct, Set<String> missed
});


$LessonModelCopyWith<$Res>? get lesson;

}
/// @nodoc
class _$QuizStateCopyWithImpl<$Res>
    implements $QuizStateCopyWith<$Res> {
  _$QuizStateCopyWithImpl(this._self, this._then);

  final QuizState _self;
  final $Res Function(QuizState) _then;

/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadStatus = null,Object? lesson = freezed,Object? listening = null,Object? questions = null,Object? index = null,Object? picked = freezed,Object? built = null,Object? correct = null,Object? missed = null,}) {
  return _then(_self.copyWith(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as VarStatus,lesson: freezed == lesson ? _self.lesson : lesson // ignore: cast_nullable_to_non_nullable
as LessonModel?,listening: null == listening ? _self.listening : listening // ignore: cast_nullable_to_non_nullable
as bool,questions: null == questions ? _self.questions : questions // ignore: cast_nullable_to_non_nullable
as List<Exercise>,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,picked: freezed == picked ? _self.picked : picked // ignore: cast_nullable_to_non_nullable
as int?,built: null == built ? _self.built : built // ignore: cast_nullable_to_non_nullable
as List<int>,correct: null == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as int,missed: null == missed ? _self.missed : missed // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}
/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LessonModelCopyWith<$Res>? get lesson {
    if (_self.lesson == null) {
    return null;
  }

  return $LessonModelCopyWith<$Res>(_self.lesson!, (value) {
    return _then(_self.copyWith(lesson: value));
  });
}
}


/// Adds pattern-matching-related methods to [QuizState].
extension QuizStatePatterns on QuizState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( VarStatus loadStatus,  LessonModel? lesson,  bool listening,  List<Exercise> questions,  int index,  int? picked,  List<int> built,  int correct,  Set<String> missed)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadStatus,_that.lesson,_that.listening,_that.questions,_that.index,_that.picked,_that.built,_that.correct,_that.missed);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( VarStatus loadStatus,  LessonModel? lesson,  bool listening,  List<Exercise> questions,  int index,  int? picked,  List<int> built,  int correct,  Set<String> missed)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadStatus,_that.lesson,_that.listening,_that.questions,_that.index,_that.picked,_that.built,_that.correct,_that.missed);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( VarStatus loadStatus,  LessonModel? lesson,  bool listening,  List<Exercise> questions,  int index,  int? picked,  List<int> built,  int correct,  Set<String> missed)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadStatus,_that.lesson,_that.listening,_that.questions,_that.index,_that.picked,_that.built,_that.correct,_that.missed);case _:
  return null;

}
}

}

/// @nodoc


class _Initial extends QuizState {
  const _Initial({this.loadStatus = const VarStatus(), this.lesson, this.listening = false, final  List<Exercise> questions = const [], this.index = 0, this.picked, final  List<int> built = const [], this.correct = 0, final  Set<String> missed = const {}}): _questions = questions,_built = built,_missed = missed,super._();
  

@override@JsonKey() final  VarStatus loadStatus;
@override final  LessonModel? lesson;
/// Arabic-only listening practice instead of the lesson quiz.
@override@JsonKey() final  bool listening;
 final  List<Exercise> _questions;
@override@JsonKey() List<Exercise> get questions {
  if (_questions is EqualUnmodifiableListView) return _questions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questions);
}

@override@JsonKey() final  int index;
/// Option chosen for the current question; null until the user answers.
/// For build, speak and write: 0 = right, 1 = wrong.
@override final  int? picked;
/// Tile indexes placed so far (build questions).
 final  List<int> _built;
/// Tile indexes placed so far (build questions).
@override@JsonKey() List<int> get built {
  if (_built is EqualUnmodifiableListView) return _built;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_built);
}

@override@JsonKey() final  int correct;
/// Words answered wrong; they go back into today's review.
 final  Set<String> _missed;
/// Words answered wrong; they go back into today's review.
@override@JsonKey() Set<String> get missed {
  if (_missed is EqualUnmodifiableSetView) return _missed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_missed);
}


/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.lesson, lesson) || other.lesson == lesson)&&(identical(other.listening, listening) || other.listening == listening)&&const DeepCollectionEquality().equals(other._questions, _questions)&&(identical(other.index, index) || other.index == index)&&(identical(other.picked, picked) || other.picked == picked)&&const DeepCollectionEquality().equals(other._built, _built)&&(identical(other.correct, correct) || other.correct == correct)&&const DeepCollectionEquality().equals(other._missed, _missed));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,lesson,listening,const DeepCollectionEquality().hash(_questions),index,picked,const DeepCollectionEquality().hash(_built),correct,const DeepCollectionEquality().hash(_missed));

@override
String toString() {
  return 'QuizState.initial(loadStatus: $loadStatus, lesson: $lesson, listening: $listening, questions: $questions, index: $index, picked: $picked, built: $built, correct: $correct, missed: $missed)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $QuizStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 VarStatus loadStatus, LessonModel? lesson, bool listening, List<Exercise> questions, int index, int? picked, List<int> built, int correct, Set<String> missed
});


@override $LessonModelCopyWith<$Res>? get lesson;

}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadStatus = null,Object? lesson = freezed,Object? listening = null,Object? questions = null,Object? index = null,Object? picked = freezed,Object? built = null,Object? correct = null,Object? missed = null,}) {
  return _then(_Initial(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as VarStatus,lesson: freezed == lesson ? _self.lesson : lesson // ignore: cast_nullable_to_non_nullable
as LessonModel?,listening: null == listening ? _self.listening : listening // ignore: cast_nullable_to_non_nullable
as bool,questions: null == questions ? _self._questions : questions // ignore: cast_nullable_to_non_nullable
as List<Exercise>,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,picked: freezed == picked ? _self.picked : picked // ignore: cast_nullable_to_non_nullable
as int?,built: null == built ? _self._built : built // ignore: cast_nullable_to_non_nullable
as List<int>,correct: null == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as int,missed: null == missed ? _self._missed : missed // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LessonModelCopyWith<$Res>? get lesson {
    if (_self.lesson == null) {
    return null;
  }

  return $LessonModelCopyWith<$Res>(_self.lesson!, (value) {
    return _then(_self.copyWith(lesson: value));
  });
}
}

// dart format on
