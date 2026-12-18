// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'courses_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoursesState {

 VarStatus get loadStatus; List<CourseModel> get courses;/// Lesson count by course id.
 Map<String, int> get total;/// Passed lessons by course id.
 Map<String, int> get passed;/// Lesson for the Continue card, and its course.
 LessonModel? get next; CourseModel? get nextCourse;/// Days in a row with practice.
 int get streak;/// Flashcards due now.
 int get due;
/// Create a copy of CoursesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoursesStateCopyWith<CoursesState> get copyWith => _$CoursesStateCopyWithImpl<CoursesState>(this as CoursesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoursesState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&const DeepCollectionEquality().equals(other.courses, courses)&&const DeepCollectionEquality().equals(other.total, total)&&const DeepCollectionEquality().equals(other.passed, passed)&&(identical(other.next, next) || other.next == next)&&(identical(other.nextCourse, nextCourse) || other.nextCourse == nextCourse)&&(identical(other.streak, streak) || other.streak == streak)&&(identical(other.due, due) || other.due == due));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,const DeepCollectionEquality().hash(courses),const DeepCollectionEquality().hash(total),const DeepCollectionEquality().hash(passed),next,nextCourse,streak,due);

@override
String toString() {
  return 'CoursesState(loadStatus: $loadStatus, courses: $courses, total: $total, passed: $passed, next: $next, nextCourse: $nextCourse, streak: $streak, due: $due)';
}


}

/// @nodoc
abstract mixin class $CoursesStateCopyWith<$Res>  {
  factory $CoursesStateCopyWith(CoursesState value, $Res Function(CoursesState) _then) = _$CoursesStateCopyWithImpl;
@useResult
$Res call({
 VarStatus loadStatus, List<CourseModel> courses, Map<String, int> total, Map<String, int> passed, LessonModel? next, CourseModel? nextCourse, int streak, int due
});


$LessonModelCopyWith<$Res>? get next;$CourseModelCopyWith<$Res>? get nextCourse;

}
/// @nodoc
class _$CoursesStateCopyWithImpl<$Res>
    implements $CoursesStateCopyWith<$Res> {
  _$CoursesStateCopyWithImpl(this._self, this._then);

  final CoursesState _self;
  final $Res Function(CoursesState) _then;

/// Create a copy of CoursesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadStatus = null,Object? courses = null,Object? total = null,Object? passed = null,Object? next = freezed,Object? nextCourse = freezed,Object? streak = null,Object? due = null,}) {
  return _then(_self.copyWith(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as VarStatus,courses: null == courses ? _self.courses : courses // ignore: cast_nullable_to_non_nullable
as List<CourseModel>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Map<String, int>,passed: null == passed ? _self.passed : passed // ignore: cast_nullable_to_non_nullable
as Map<String, int>,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as LessonModel?,nextCourse: freezed == nextCourse ? _self.nextCourse : nextCourse // ignore: cast_nullable_to_non_nullable
as CourseModel?,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,due: null == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of CoursesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LessonModelCopyWith<$Res>? get next {
    if (_self.next == null) {
    return null;
  }

  return $LessonModelCopyWith<$Res>(_self.next!, (value) {
    return _then(_self.copyWith(next: value));
  });
}/// Create a copy of CoursesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CourseModelCopyWith<$Res>? get nextCourse {
    if (_self.nextCourse == null) {
    return null;
  }

  return $CourseModelCopyWith<$Res>(_self.nextCourse!, (value) {
    return _then(_self.copyWith(nextCourse: value));
  });
}
}


/// Adds pattern-matching-related methods to [CoursesState].
extension CoursesStatePatterns on CoursesState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( VarStatus loadStatus,  List<CourseModel> courses,  Map<String, int> total,  Map<String, int> passed,  LessonModel? next,  CourseModel? nextCourse,  int streak,  int due)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadStatus,_that.courses,_that.total,_that.passed,_that.next,_that.nextCourse,_that.streak,_that.due);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( VarStatus loadStatus,  List<CourseModel> courses,  Map<String, int> total,  Map<String, int> passed,  LessonModel? next,  CourseModel? nextCourse,  int streak,  int due)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadStatus,_that.courses,_that.total,_that.passed,_that.next,_that.nextCourse,_that.streak,_that.due);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( VarStatus loadStatus,  List<CourseModel> courses,  Map<String, int> total,  Map<String, int> passed,  LessonModel? next,  CourseModel? nextCourse,  int streak,  int due)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadStatus,_that.courses,_that.total,_that.passed,_that.next,_that.nextCourse,_that.streak,_that.due);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements CoursesState {
  const _Initial({this.loadStatus = const VarStatus(), final  List<CourseModel> courses = const [], final  Map<String, int> total = const {}, final  Map<String, int> passed = const {}, this.next, this.nextCourse, this.streak = 0, this.due = 0}): _courses = courses,_total = total,_passed = passed;
  

@override@JsonKey() final  VarStatus loadStatus;
 final  List<CourseModel> _courses;
@override@JsonKey() List<CourseModel> get courses {
  if (_courses is EqualUnmodifiableListView) return _courses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_courses);
}

/// Lesson count by course id.
 final  Map<String, int> _total;
/// Lesson count by course id.
@override@JsonKey() Map<String, int> get total {
  if (_total is EqualUnmodifiableMapView) return _total;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_total);
}

/// Passed lessons by course id.
 final  Map<String, int> _passed;
/// Passed lessons by course id.
@override@JsonKey() Map<String, int> get passed {
  if (_passed is EqualUnmodifiableMapView) return _passed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_passed);
}

/// Lesson for the Continue card, and its course.
@override final  LessonModel? next;
@override final  CourseModel? nextCourse;
/// Days in a row with practice.
@override@JsonKey() final  int streak;
/// Flashcards due now.
@override@JsonKey() final  int due;

/// Create a copy of CoursesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&const DeepCollectionEquality().equals(other._courses, _courses)&&const DeepCollectionEquality().equals(other._total, _total)&&const DeepCollectionEquality().equals(other._passed, _passed)&&(identical(other.next, next) || other.next == next)&&(identical(other.nextCourse, nextCourse) || other.nextCourse == nextCourse)&&(identical(other.streak, streak) || other.streak == streak)&&(identical(other.due, due) || other.due == due));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,const DeepCollectionEquality().hash(_courses),const DeepCollectionEquality().hash(_total),const DeepCollectionEquality().hash(_passed),next,nextCourse,streak,due);

@override
String toString() {
  return 'CoursesState.initial(loadStatus: $loadStatus, courses: $courses, total: $total, passed: $passed, next: $next, nextCourse: $nextCourse, streak: $streak, due: $due)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $CoursesStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 VarStatus loadStatus, List<CourseModel> courses, Map<String, int> total, Map<String, int> passed, LessonModel? next, CourseModel? nextCourse, int streak, int due
});


@override $LessonModelCopyWith<$Res>? get next;@override $CourseModelCopyWith<$Res>? get nextCourse;

}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of CoursesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadStatus = null,Object? courses = null,Object? total = null,Object? passed = null,Object? next = freezed,Object? nextCourse = freezed,Object? streak = null,Object? due = null,}) {
  return _then(_Initial(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as VarStatus,courses: null == courses ? _self._courses : courses // ignore: cast_nullable_to_non_nullable
as List<CourseModel>,total: null == total ? _self._total : total // ignore: cast_nullable_to_non_nullable
as Map<String, int>,passed: null == passed ? _self._passed : passed // ignore: cast_nullable_to_non_nullable
as Map<String, int>,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as LessonModel?,nextCourse: freezed == nextCourse ? _self.nextCourse : nextCourse // ignore: cast_nullable_to_non_nullable
as CourseModel?,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,due: null == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of CoursesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LessonModelCopyWith<$Res>? get next {
    if (_self.next == null) {
    return null;
  }

  return $LessonModelCopyWith<$Res>(_self.next!, (value) {
    return _then(_self.copyWith(next: value));
  });
}/// Create a copy of CoursesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CourseModelCopyWith<$Res>? get nextCourse {
    if (_self.nextCourse == null) {
    return null;
  }

  return $CourseModelCopyWith<$Res>(_self.nextCourse!, (value) {
    return _then(_self.copyWith(nextCourse: value));
  });
}
}

// dart format on
