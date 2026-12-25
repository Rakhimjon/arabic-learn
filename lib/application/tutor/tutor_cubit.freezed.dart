// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tutor_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TutorState implements DiagnosticableTreeMixin {

 TutorStage get stage; int get progress; List<TutorMessage> get messages; bool get isAnswering;/// Gemini answers over the internet; else Gemma on this device.
 bool get online;/// Gemma is on this device.
 bool get offlineInstalled;/// Talks only in simple Arabic and reads answers aloud.
 bool get arabicOnly;/// The role-play going on; null in a normal chat.
 TutorScene? get scene;/// The last opened lesson, which the tutor practises.
 LessonModel? get lesson;
/// Create a copy of TutorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TutorStateCopyWith<TutorState> get copyWith => _$TutorStateCopyWithImpl<TutorState>(this as TutorState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'TutorState'))
    ..add(DiagnosticsProperty('stage', stage))..add(DiagnosticsProperty('progress', progress))..add(DiagnosticsProperty('messages', messages))..add(DiagnosticsProperty('isAnswering', isAnswering))..add(DiagnosticsProperty('online', online))..add(DiagnosticsProperty('offlineInstalled', offlineInstalled))..add(DiagnosticsProperty('arabicOnly', arabicOnly))..add(DiagnosticsProperty('scene', scene))..add(DiagnosticsProperty('lesson', lesson));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TutorState&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.progress, progress) || other.progress == progress)&&const DeepCollectionEquality().equals(other.messages, messages)&&(identical(other.isAnswering, isAnswering) || other.isAnswering == isAnswering)&&(identical(other.online, online) || other.online == online)&&(identical(other.offlineInstalled, offlineInstalled) || other.offlineInstalled == offlineInstalled)&&(identical(other.arabicOnly, arabicOnly) || other.arabicOnly == arabicOnly)&&(identical(other.scene, scene) || other.scene == scene)&&(identical(other.lesson, lesson) || other.lesson == lesson));
}


@override
int get hashCode => Object.hash(runtimeType,stage,progress,const DeepCollectionEquality().hash(messages),isAnswering,online,offlineInstalled,arabicOnly,scene,lesson);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'TutorState(stage: $stage, progress: $progress, messages: $messages, isAnswering: $isAnswering, online: $online, offlineInstalled: $offlineInstalled, arabicOnly: $arabicOnly, scene: $scene, lesson: $lesson)';
}


}

/// @nodoc
abstract mixin class $TutorStateCopyWith<$Res>  {
  factory $TutorStateCopyWith(TutorState value, $Res Function(TutorState) _then) = _$TutorStateCopyWithImpl;
@useResult
$Res call({
 TutorStage stage, int progress, List<TutorMessage> messages, bool isAnswering, bool online, bool offlineInstalled, bool arabicOnly, TutorScene? scene, LessonModel? lesson
});


$LessonModelCopyWith<$Res>? get lesson;

}
/// @nodoc
class _$TutorStateCopyWithImpl<$Res>
    implements $TutorStateCopyWith<$Res> {
  _$TutorStateCopyWithImpl(this._self, this._then);

  final TutorState _self;
  final $Res Function(TutorState) _then;

/// Create a copy of TutorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stage = null,Object? progress = null,Object? messages = null,Object? isAnswering = null,Object? online = null,Object? offlineInstalled = null,Object? arabicOnly = null,Object? scene = freezed,Object? lesson = freezed,}) {
  return _then(_self.copyWith(
stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as TutorStage,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as int,messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<TutorMessage>,isAnswering: null == isAnswering ? _self.isAnswering : isAnswering // ignore: cast_nullable_to_non_nullable
as bool,online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as bool,offlineInstalled: null == offlineInstalled ? _self.offlineInstalled : offlineInstalled // ignore: cast_nullable_to_non_nullable
as bool,arabicOnly: null == arabicOnly ? _self.arabicOnly : arabicOnly // ignore: cast_nullable_to_non_nullable
as bool,scene: freezed == scene ? _self.scene : scene // ignore: cast_nullable_to_non_nullable
as TutorScene?,lesson: freezed == lesson ? _self.lesson : lesson // ignore: cast_nullable_to_non_nullable
as LessonModel?,
  ));
}
/// Create a copy of TutorState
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


/// Adds pattern-matching-related methods to [TutorState].
extension TutorStatePatterns on TutorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TutorState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TutorState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TutorState value)  $default,){
final _that = this;
switch (_that) {
case _TutorState():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TutorState value)?  $default,){
final _that = this;
switch (_that) {
case _TutorState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TutorStage stage,  int progress,  List<TutorMessage> messages,  bool isAnswering,  bool online,  bool offlineInstalled,  bool arabicOnly,  TutorScene? scene,  LessonModel? lesson)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TutorState() when $default != null:
return $default(_that.stage,_that.progress,_that.messages,_that.isAnswering,_that.online,_that.offlineInstalled,_that.arabicOnly,_that.scene,_that.lesson);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TutorStage stage,  int progress,  List<TutorMessage> messages,  bool isAnswering,  bool online,  bool offlineInstalled,  bool arabicOnly,  TutorScene? scene,  LessonModel? lesson)  $default,) {final _that = this;
switch (_that) {
case _TutorState():
return $default(_that.stage,_that.progress,_that.messages,_that.isAnswering,_that.online,_that.offlineInstalled,_that.arabicOnly,_that.scene,_that.lesson);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TutorStage stage,  int progress,  List<TutorMessage> messages,  bool isAnswering,  bool online,  bool offlineInstalled,  bool arabicOnly,  TutorScene? scene,  LessonModel? lesson)?  $default,) {final _that = this;
switch (_that) {
case _TutorState() when $default != null:
return $default(_that.stage,_that.progress,_that.messages,_that.isAnswering,_that.online,_that.offlineInstalled,_that.arabicOnly,_that.scene,_that.lesson);case _:
  return null;

}
}

}

/// @nodoc


class _TutorState extends TutorState with DiagnosticableTreeMixin {
  const _TutorState({this.stage = TutorStage.checking, this.progress = 0, final  List<TutorMessage> messages = const [], this.isAnswering = false, this.online = false, this.offlineInstalled = false, this.arabicOnly = false, this.scene, this.lesson}): _messages = messages,super._();
  

@override@JsonKey() final  TutorStage stage;
@override@JsonKey() final  int progress;
 final  List<TutorMessage> _messages;
@override@JsonKey() List<TutorMessage> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

@override@JsonKey() final  bool isAnswering;
/// Gemini answers over the internet; else Gemma on this device.
@override@JsonKey() final  bool online;
/// Gemma is on this device.
@override@JsonKey() final  bool offlineInstalled;
/// Talks only in simple Arabic and reads answers aloud.
@override@JsonKey() final  bool arabicOnly;
/// The role-play going on; null in a normal chat.
@override final  TutorScene? scene;
/// The last opened lesson, which the tutor practises.
@override final  LessonModel? lesson;

/// Create a copy of TutorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TutorStateCopyWith<_TutorState> get copyWith => __$TutorStateCopyWithImpl<_TutorState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'TutorState'))
    ..add(DiagnosticsProperty('stage', stage))..add(DiagnosticsProperty('progress', progress))..add(DiagnosticsProperty('messages', messages))..add(DiagnosticsProperty('isAnswering', isAnswering))..add(DiagnosticsProperty('online', online))..add(DiagnosticsProperty('offlineInstalled', offlineInstalled))..add(DiagnosticsProperty('arabicOnly', arabicOnly))..add(DiagnosticsProperty('scene', scene))..add(DiagnosticsProperty('lesson', lesson));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TutorState&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.progress, progress) || other.progress == progress)&&const DeepCollectionEquality().equals(other._messages, _messages)&&(identical(other.isAnswering, isAnswering) || other.isAnswering == isAnswering)&&(identical(other.online, online) || other.online == online)&&(identical(other.offlineInstalled, offlineInstalled) || other.offlineInstalled == offlineInstalled)&&(identical(other.arabicOnly, arabicOnly) || other.arabicOnly == arabicOnly)&&(identical(other.scene, scene) || other.scene == scene)&&(identical(other.lesson, lesson) || other.lesson == lesson));
}


@override
int get hashCode => Object.hash(runtimeType,stage,progress,const DeepCollectionEquality().hash(_messages),isAnswering,online,offlineInstalled,arabicOnly,scene,lesson);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'TutorState(stage: $stage, progress: $progress, messages: $messages, isAnswering: $isAnswering, online: $online, offlineInstalled: $offlineInstalled, arabicOnly: $arabicOnly, scene: $scene, lesson: $lesson)';
}


}

/// @nodoc
abstract mixin class _$TutorStateCopyWith<$Res> implements $TutorStateCopyWith<$Res> {
  factory _$TutorStateCopyWith(_TutorState value, $Res Function(_TutorState) _then) = __$TutorStateCopyWithImpl;
@override @useResult
$Res call({
 TutorStage stage, int progress, List<TutorMessage> messages, bool isAnswering, bool online, bool offlineInstalled, bool arabicOnly, TutorScene? scene, LessonModel? lesson
});


@override $LessonModelCopyWith<$Res>? get lesson;

}
/// @nodoc
class __$TutorStateCopyWithImpl<$Res>
    implements _$TutorStateCopyWith<$Res> {
  __$TutorStateCopyWithImpl(this._self, this._then);

  final _TutorState _self;
  final $Res Function(_TutorState) _then;

/// Create a copy of TutorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stage = null,Object? progress = null,Object? messages = null,Object? isAnswering = null,Object? online = null,Object? offlineInstalled = null,Object? arabicOnly = null,Object? scene = freezed,Object? lesson = freezed,}) {
  return _then(_TutorState(
stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as TutorStage,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as int,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<TutorMessage>,isAnswering: null == isAnswering ? _self.isAnswering : isAnswering // ignore: cast_nullable_to_non_nullable
as bool,online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as bool,offlineInstalled: null == offlineInstalled ? _self.offlineInstalled : offlineInstalled // ignore: cast_nullable_to_non_nullable
as bool,arabicOnly: null == arabicOnly ? _self.arabicOnly : arabicOnly // ignore: cast_nullable_to_non_nullable
as bool,scene: freezed == scene ? _self.scene : scene // ignore: cast_nullable_to_non_nullable
as TutorScene?,lesson: freezed == lesson ? _self.lesson : lesson // ignore: cast_nullable_to_non_nullable
as LessonModel?,
  ));
}

/// Create a copy of TutorState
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
