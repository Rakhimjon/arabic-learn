// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LessonState {

 VarStatus get loadStatus; LessonModel? get lesson; VideoModel? get video;/// Best quiz percent; null when never taken.
 int? get bestScore;/// How many times the notebook task was finished.
 int get notebookTimes;/// How many times the typing task was finished.
 int get typingTimes;/// Open step: words, explanation, examples, practice.
 int get step;
/// Create a copy of LessonState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonStateCopyWith<LessonState> get copyWith => _$LessonStateCopyWithImpl<LessonState>(this as LessonState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.lesson, lesson) || other.lesson == lesson)&&(identical(other.video, video) || other.video == video)&&(identical(other.bestScore, bestScore) || other.bestScore == bestScore)&&(identical(other.notebookTimes, notebookTimes) || other.notebookTimes == notebookTimes)&&(identical(other.typingTimes, typingTimes) || other.typingTimes == typingTimes)&&(identical(other.step, step) || other.step == step));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,lesson,video,bestScore,notebookTimes,typingTimes,step);

@override
String toString() {
  return 'LessonState(loadStatus: $loadStatus, lesson: $lesson, video: $video, bestScore: $bestScore, notebookTimes: $notebookTimes, typingTimes: $typingTimes, step: $step)';
}


}

/// @nodoc
abstract mixin class $LessonStateCopyWith<$Res>  {
  factory $LessonStateCopyWith(LessonState value, $Res Function(LessonState) _then) = _$LessonStateCopyWithImpl;
@useResult
$Res call({
 VarStatus loadStatus, LessonModel? lesson, VideoModel? video, int? bestScore, int notebookTimes, int typingTimes, int step
});


$LessonModelCopyWith<$Res>? get lesson;$VideoModelCopyWith<$Res>? get video;

}
/// @nodoc
class _$LessonStateCopyWithImpl<$Res>
    implements $LessonStateCopyWith<$Res> {
  _$LessonStateCopyWithImpl(this._self, this._then);

  final LessonState _self;
  final $Res Function(LessonState) _then;

/// Create a copy of LessonState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadStatus = null,Object? lesson = freezed,Object? video = freezed,Object? bestScore = freezed,Object? notebookTimes = null,Object? typingTimes = null,Object? step = null,}) {
  return _then(_self.copyWith(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as VarStatus,lesson: freezed == lesson ? _self.lesson : lesson // ignore: cast_nullable_to_non_nullable
as LessonModel?,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as VideoModel?,bestScore: freezed == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as int?,notebookTimes: null == notebookTimes ? _self.notebookTimes : notebookTimes // ignore: cast_nullable_to_non_nullable
as int,typingTimes: null == typingTimes ? _self.typingTimes : typingTimes // ignore: cast_nullable_to_non_nullable
as int,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of LessonState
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
}/// Create a copy of LessonState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoModelCopyWith<$Res>? get video {
    if (_self.video == null) {
    return null;
  }

  return $VideoModelCopyWith<$Res>(_self.video!, (value) {
    return _then(_self.copyWith(video: value));
  });
}
}


/// Adds pattern-matching-related methods to [LessonState].
extension LessonStatePatterns on LessonState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( VarStatus loadStatus,  LessonModel? lesson,  VideoModel? video,  int? bestScore,  int notebookTimes,  int typingTimes,  int step)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadStatus,_that.lesson,_that.video,_that.bestScore,_that.notebookTimes,_that.typingTimes,_that.step);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( VarStatus loadStatus,  LessonModel? lesson,  VideoModel? video,  int? bestScore,  int notebookTimes,  int typingTimes,  int step)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadStatus,_that.lesson,_that.video,_that.bestScore,_that.notebookTimes,_that.typingTimes,_that.step);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( VarStatus loadStatus,  LessonModel? lesson,  VideoModel? video,  int? bestScore,  int notebookTimes,  int typingTimes,  int step)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadStatus,_that.lesson,_that.video,_that.bestScore,_that.notebookTimes,_that.typingTimes,_that.step);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements LessonState {
  const _Initial({this.loadStatus = const VarStatus(), this.lesson, this.video, this.bestScore, this.notebookTimes = 0, this.typingTimes = 0, this.step = 0});
  

@override@JsonKey() final  VarStatus loadStatus;
@override final  LessonModel? lesson;
@override final  VideoModel? video;
/// Best quiz percent; null when never taken.
@override final  int? bestScore;
/// How many times the notebook task was finished.
@override@JsonKey() final  int notebookTimes;
/// How many times the typing task was finished.
@override@JsonKey() final  int typingTimes;
/// Open step: words, explanation, examples, practice.
@override@JsonKey() final  int step;

/// Create a copy of LessonState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.lesson, lesson) || other.lesson == lesson)&&(identical(other.video, video) || other.video == video)&&(identical(other.bestScore, bestScore) || other.bestScore == bestScore)&&(identical(other.notebookTimes, notebookTimes) || other.notebookTimes == notebookTimes)&&(identical(other.typingTimes, typingTimes) || other.typingTimes == typingTimes)&&(identical(other.step, step) || other.step == step));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,lesson,video,bestScore,notebookTimes,typingTimes,step);

@override
String toString() {
  return 'LessonState.initial(loadStatus: $loadStatus, lesson: $lesson, video: $video, bestScore: $bestScore, notebookTimes: $notebookTimes, typingTimes: $typingTimes, step: $step)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $LessonStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 VarStatus loadStatus, LessonModel? lesson, VideoModel? video, int? bestScore, int notebookTimes, int typingTimes, int step
});


@override $LessonModelCopyWith<$Res>? get lesson;@override $VideoModelCopyWith<$Res>? get video;

}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of LessonState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadStatus = null,Object? lesson = freezed,Object? video = freezed,Object? bestScore = freezed,Object? notebookTimes = null,Object? typingTimes = null,Object? step = null,}) {
  return _then(_Initial(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as VarStatus,lesson: freezed == lesson ? _self.lesson : lesson // ignore: cast_nullable_to_non_nullable
as LessonModel?,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as VideoModel?,bestScore: freezed == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as int?,notebookTimes: null == notebookTimes ? _self.notebookTimes : notebookTimes // ignore: cast_nullable_to_non_nullable
as int,typingTimes: null == typingTimes ? _self.typingTimes : typingTimes // ignore: cast_nullable_to_non_nullable
as int,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of LessonState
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
}/// Create a copy of LessonState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoModelCopyWith<$Res>? get video {
    if (_self.video == null) {
    return null;
  }

  return $VideoModelCopyWith<$Res>(_self.video!, (value) {
    return _then(_self.copyWith(video: value));
  });
}
}

// dart format on
