// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'speak_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SpeakState {

 VarStatus get loadStatus;/// Lesson number inside its course.
 int? get number; SpeakMode get mode;/// Enough known words with a picture to ask about.
 bool get canAnswer;/// This round's lines; one rated hard is added again at the end.
 List<SpeakLine> get queue; int get index; SpeakStep get step;/// Share of the words heard, 0 to 1; null when the mic was not used.
 double? get match;
/// Create a copy of SpeakState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpeakStateCopyWith<SpeakState> get copyWith => _$SpeakStateCopyWithImpl<SpeakState>(this as SpeakState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpeakState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.number, number) || other.number == number)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.canAnswer, canAnswer) || other.canAnswer == canAnswer)&&const DeepCollectionEquality().equals(other.queue, queue)&&(identical(other.index, index) || other.index == index)&&(identical(other.step, step) || other.step == step)&&(identical(other.match, match) || other.match == match));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,number,mode,canAnswer,const DeepCollectionEquality().hash(queue),index,step,match);

@override
String toString() {
  return 'SpeakState(loadStatus: $loadStatus, number: $number, mode: $mode, canAnswer: $canAnswer, queue: $queue, index: $index, step: $step, match: $match)';
}


}

/// @nodoc
abstract mixin class $SpeakStateCopyWith<$Res>  {
  factory $SpeakStateCopyWith(SpeakState value, $Res Function(SpeakState) _then) = _$SpeakStateCopyWithImpl;
@useResult
$Res call({
 VarStatus loadStatus, int? number, SpeakMode mode, bool canAnswer, List<SpeakLine> queue, int index, SpeakStep step, double? match
});




}
/// @nodoc
class _$SpeakStateCopyWithImpl<$Res>
    implements $SpeakStateCopyWith<$Res> {
  _$SpeakStateCopyWithImpl(this._self, this._then);

  final SpeakState _self;
  final $Res Function(SpeakState) _then;

/// Create a copy of SpeakState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadStatus = null,Object? number = freezed,Object? mode = null,Object? canAnswer = null,Object? queue = null,Object? index = null,Object? step = null,Object? match = freezed,}) {
  return _then(_self.copyWith(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as VarStatus,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int?,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as SpeakMode,canAnswer: null == canAnswer ? _self.canAnswer : canAnswer // ignore: cast_nullable_to_non_nullable
as bool,queue: null == queue ? _self.queue : queue // ignore: cast_nullable_to_non_nullable
as List<SpeakLine>,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as SpeakStep,match: freezed == match ? _self.match : match // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [SpeakState].
extension SpeakStatePatterns on SpeakState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( VarStatus loadStatus,  int? number,  SpeakMode mode,  bool canAnswer,  List<SpeakLine> queue,  int index,  SpeakStep step,  double? match)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadStatus,_that.number,_that.mode,_that.canAnswer,_that.queue,_that.index,_that.step,_that.match);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( VarStatus loadStatus,  int? number,  SpeakMode mode,  bool canAnswer,  List<SpeakLine> queue,  int index,  SpeakStep step,  double? match)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadStatus,_that.number,_that.mode,_that.canAnswer,_that.queue,_that.index,_that.step,_that.match);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( VarStatus loadStatus,  int? number,  SpeakMode mode,  bool canAnswer,  List<SpeakLine> queue,  int index,  SpeakStep step,  double? match)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadStatus,_that.number,_that.mode,_that.canAnswer,_that.queue,_that.index,_that.step,_that.match);case _:
  return null;

}
}

}

/// @nodoc


class _Initial extends SpeakState {
  const _Initial({this.loadStatus = const VarStatus(), this.number, this.mode = SpeakMode.byEar, this.canAnswer = false, final  List<SpeakLine> queue = const [], this.index = 0, this.step = SpeakStep.listen, this.match}): _queue = queue,super._();
  

@override@JsonKey() final  VarStatus loadStatus;
/// Lesson number inside its course.
@override final  int? number;
@override@JsonKey() final  SpeakMode mode;
/// Enough known words with a picture to ask about.
@override@JsonKey() final  bool canAnswer;
/// This round's lines; one rated hard is added again at the end.
 final  List<SpeakLine> _queue;
/// This round's lines; one rated hard is added again at the end.
@override@JsonKey() List<SpeakLine> get queue {
  if (_queue is EqualUnmodifiableListView) return _queue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_queue);
}

@override@JsonKey() final  int index;
@override@JsonKey() final  SpeakStep step;
/// Share of the words heard, 0 to 1; null when the mic was not used.
@override final  double? match;

/// Create a copy of SpeakState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.number, number) || other.number == number)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.canAnswer, canAnswer) || other.canAnswer == canAnswer)&&const DeepCollectionEquality().equals(other._queue, _queue)&&(identical(other.index, index) || other.index == index)&&(identical(other.step, step) || other.step == step)&&(identical(other.match, match) || other.match == match));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,number,mode,canAnswer,const DeepCollectionEquality().hash(_queue),index,step,match);

@override
String toString() {
  return 'SpeakState.initial(loadStatus: $loadStatus, number: $number, mode: $mode, canAnswer: $canAnswer, queue: $queue, index: $index, step: $step, match: $match)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $SpeakStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 VarStatus loadStatus, int? number, SpeakMode mode, bool canAnswer, List<SpeakLine> queue, int index, SpeakStep step, double? match
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of SpeakState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadStatus = null,Object? number = freezed,Object? mode = null,Object? canAnswer = null,Object? queue = null,Object? index = null,Object? step = null,Object? match = freezed,}) {
  return _then(_Initial(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as VarStatus,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int?,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as SpeakMode,canAnswer: null == canAnswer ? _self.canAnswer : canAnswer // ignore: cast_nullable_to_non_nullable
as bool,queue: null == queue ? _self._queue : queue // ignore: cast_nullable_to_non_nullable
as List<SpeakLine>,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as SpeakStep,match: freezed == match ? _self.match : match // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
