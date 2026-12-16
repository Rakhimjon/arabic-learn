// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lessons_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LessonsState {

 VarStatus get loadStatus; CourseModel? get course; List<LessonModel> get lessons;/// Best quiz percent by lesson id.
 Map<int, int> get scores;
/// Create a copy of LessonsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonsStateCopyWith<LessonsState> get copyWith => _$LessonsStateCopyWithImpl<LessonsState>(this as LessonsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonsState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.course, course) || other.course == course)&&const DeepCollectionEquality().equals(other.lessons, lessons)&&const DeepCollectionEquality().equals(other.scores, scores));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,course,const DeepCollectionEquality().hash(lessons),const DeepCollectionEquality().hash(scores));

@override
String toString() {
  return 'LessonsState(loadStatus: $loadStatus, course: $course, lessons: $lessons, scores: $scores)';
}


}

/// @nodoc
abstract mixin class $LessonsStateCopyWith<$Res>  {
  factory $LessonsStateCopyWith(LessonsState value, $Res Function(LessonsState) _then) = _$LessonsStateCopyWithImpl;
@useResult
$Res call({
 VarStatus loadStatus, CourseModel? course, List<LessonModel> lessons, Map<int, int> scores
});


$CourseModelCopyWith<$Res>? get course;

}
/// @nodoc
class _$LessonsStateCopyWithImpl<$Res>
    implements $LessonsStateCopyWith<$Res> {
  _$LessonsStateCopyWithImpl(this._self, this._then);

  final LessonsState _self;
  final $Res Function(LessonsState) _then;

/// Create a copy of LessonsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadStatus = null,Object? course = freezed,Object? lessons = null,Object? scores = null,}) {
  return _then(_self.copyWith(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as VarStatus,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as CourseModel?,lessons: null == lessons ? _self.lessons : lessons // ignore: cast_nullable_to_non_nullable
as List<LessonModel>,scores: null == scores ? _self.scores : scores // ignore: cast_nullable_to_non_nullable
as Map<int, int>,
  ));
}
/// Create a copy of LessonsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CourseModelCopyWith<$Res>? get course {
    if (_self.course == null) {
    return null;
  }

  return $CourseModelCopyWith<$Res>(_self.course!, (value) {
    return _then(_self.copyWith(course: value));
  });
}
}


/// Adds pattern-matching-related methods to [LessonsState].
extension LessonsStatePatterns on LessonsState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( VarStatus loadStatus,  CourseModel? course,  List<LessonModel> lessons,  Map<int, int> scores)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadStatus,_that.course,_that.lessons,_that.scores);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( VarStatus loadStatus,  CourseModel? course,  List<LessonModel> lessons,  Map<int, int> scores)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadStatus,_that.course,_that.lessons,_that.scores);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( VarStatus loadStatus,  CourseModel? course,  List<LessonModel> lessons,  Map<int, int> scores)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadStatus,_that.course,_that.lessons,_that.scores);case _:
  return null;

}
}

}

/// @nodoc


class _Initial extends LessonsState {
  const _Initial({this.loadStatus = const VarStatus(), this.course, final  List<LessonModel> lessons = const [], final  Map<int, int> scores = const {}}): _lessons = lessons,_scores = scores,super._();
  

@override@JsonKey() final  VarStatus loadStatus;
@override final  CourseModel? course;
 final  List<LessonModel> _lessons;
@override@JsonKey() List<LessonModel> get lessons {
  if (_lessons is EqualUnmodifiableListView) return _lessons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lessons);
}

/// Best quiz percent by lesson id.
 final  Map<int, int> _scores;
/// Best quiz percent by lesson id.
@override@JsonKey() Map<int, int> get scores {
  if (_scores is EqualUnmodifiableMapView) return _scores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_scores);
}


/// Create a copy of LessonsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.course, course) || other.course == course)&&const DeepCollectionEquality().equals(other._lessons, _lessons)&&const DeepCollectionEquality().equals(other._scores, _scores));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,course,const DeepCollectionEquality().hash(_lessons),const DeepCollectionEquality().hash(_scores));

@override
String toString() {
  return 'LessonsState.initial(loadStatus: $loadStatus, course: $course, lessons: $lessons, scores: $scores)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $LessonsStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 VarStatus loadStatus, CourseModel? course, List<LessonModel> lessons, Map<int, int> scores
});


@override $CourseModelCopyWith<$Res>? get course;

}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of LessonsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadStatus = null,Object? course = freezed,Object? lessons = null,Object? scores = null,}) {
  return _then(_Initial(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as VarStatus,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as CourseModel?,lessons: null == lessons ? _self._lessons : lessons // ignore: cast_nullable_to_non_nullable
as List<LessonModel>,scores: null == scores ? _self._scores : scores // ignore: cast_nullable_to_non_nullable
as Map<int, int>,
  ));
}

/// Create a copy of LessonsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CourseModelCopyWith<$Res>? get course {
    if (_self.course == null) {
    return null;
  }

  return $CourseModelCopyWith<$Res>(_self.course!, (value) {
    return _then(_self.copyWith(course: value));
  });
}
}

// dart format on
