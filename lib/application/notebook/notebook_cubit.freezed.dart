// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notebook_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotebookState {

 VarStatus get loadStatus;/// Lesson number inside its course.
 int? get number;/// What to write; a wrong line is added again at the end.
 List<NotebookTask> get queue; int get index; NotebookStep get step;/// Words written wrong at least once.
 Set<String> get missed;
/// Create a copy of NotebookState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotebookStateCopyWith<NotebookState> get copyWith => _$NotebookStateCopyWithImpl<NotebookState>(this as NotebookState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotebookState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.number, number) || other.number == number)&&const DeepCollectionEquality().equals(other.queue, queue)&&(identical(other.index, index) || other.index == index)&&(identical(other.step, step) || other.step == step)&&const DeepCollectionEquality().equals(other.missed, missed));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,number,const DeepCollectionEquality().hash(queue),index,step,const DeepCollectionEquality().hash(missed));

@override
String toString() {
  return 'NotebookState(loadStatus: $loadStatus, number: $number, queue: $queue, index: $index, step: $step, missed: $missed)';
}


}

/// @nodoc
abstract mixin class $NotebookStateCopyWith<$Res>  {
  factory $NotebookStateCopyWith(NotebookState value, $Res Function(NotebookState) _then) = _$NotebookStateCopyWithImpl;
@useResult
$Res call({
 VarStatus loadStatus, int? number, List<NotebookTask> queue, int index, NotebookStep step, Set<String> missed
});




}
/// @nodoc
class _$NotebookStateCopyWithImpl<$Res>
    implements $NotebookStateCopyWith<$Res> {
  _$NotebookStateCopyWithImpl(this._self, this._then);

  final NotebookState _self;
  final $Res Function(NotebookState) _then;

/// Create a copy of NotebookState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadStatus = null,Object? number = freezed,Object? queue = null,Object? index = null,Object? step = null,Object? missed = null,}) {
  return _then(_self.copyWith(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as VarStatus,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int?,queue: null == queue ? _self.queue : queue // ignore: cast_nullable_to_non_nullable
as List<NotebookTask>,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as NotebookStep,missed: null == missed ? _self.missed : missed // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [NotebookState].
extension NotebookStatePatterns on NotebookState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( VarStatus loadStatus,  int? number,  List<NotebookTask> queue,  int index,  NotebookStep step,  Set<String> missed)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadStatus,_that.number,_that.queue,_that.index,_that.step,_that.missed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( VarStatus loadStatus,  int? number,  List<NotebookTask> queue,  int index,  NotebookStep step,  Set<String> missed)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.loadStatus,_that.number,_that.queue,_that.index,_that.step,_that.missed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( VarStatus loadStatus,  int? number,  List<NotebookTask> queue,  int index,  NotebookStep step,  Set<String> missed)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.loadStatus,_that.number,_that.queue,_that.index,_that.step,_that.missed);case _:
  return null;

}
}

}

/// @nodoc


class _Initial extends NotebookState {
  const _Initial({this.loadStatus = const VarStatus(), this.number, final  List<NotebookTask> queue = const [], this.index = 0, this.step = NotebookStep.look, final  Set<String> missed = const {}}): _queue = queue,_missed = missed,super._();
  

@override@JsonKey() final  VarStatus loadStatus;
/// Lesson number inside its course.
@override final  int? number;
/// What to write; a wrong line is added again at the end.
 final  List<NotebookTask> _queue;
/// What to write; a wrong line is added again at the end.
@override@JsonKey() List<NotebookTask> get queue {
  if (_queue is EqualUnmodifiableListView) return _queue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_queue);
}

@override@JsonKey() final  int index;
@override@JsonKey() final  NotebookStep step;
/// Words written wrong at least once.
 final  Set<String> _missed;
/// Words written wrong at least once.
@override@JsonKey() Set<String> get missed {
  if (_missed is EqualUnmodifiableSetView) return _missed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_missed);
}


/// Create a copy of NotebookState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.number, number) || other.number == number)&&const DeepCollectionEquality().equals(other._queue, _queue)&&(identical(other.index, index) || other.index == index)&&(identical(other.step, step) || other.step == step)&&const DeepCollectionEquality().equals(other._missed, _missed));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,number,const DeepCollectionEquality().hash(_queue),index,step,const DeepCollectionEquality().hash(_missed));

@override
String toString() {
  return 'NotebookState.initial(loadStatus: $loadStatus, number: $number, queue: $queue, index: $index, step: $step, missed: $missed)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $NotebookStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 VarStatus loadStatus, int? number, List<NotebookTask> queue, int index, NotebookStep step, Set<String> missed
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of NotebookState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadStatus = null,Object? number = freezed,Object? queue = null,Object? index = null,Object? step = null,Object? missed = null,}) {
  return _then(_Initial(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as VarStatus,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int?,queue: null == queue ? _self._queue : queue // ignore: cast_nullable_to_non_nullable
as List<NotebookTask>,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as NotebookStep,missed: null == missed ? _self._missed : missed // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

// dart format on
