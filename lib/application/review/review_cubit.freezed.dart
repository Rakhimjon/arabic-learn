// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReviewState {

 int get deckSize; List<WordCard> get due; bool get isFlipped;
/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewStateCopyWith<ReviewState> get copyWith => _$ReviewStateCopyWithImpl<ReviewState>(this as ReviewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewState&&(identical(other.deckSize, deckSize) || other.deckSize == deckSize)&&const DeepCollectionEquality().equals(other.due, due)&&(identical(other.isFlipped, isFlipped) || other.isFlipped == isFlipped));
}


@override
int get hashCode => Object.hash(runtimeType,deckSize,const DeepCollectionEquality().hash(due),isFlipped);

@override
String toString() {
  return 'ReviewState(deckSize: $deckSize, due: $due, isFlipped: $isFlipped)';
}


}

/// @nodoc
abstract mixin class $ReviewStateCopyWith<$Res>  {
  factory $ReviewStateCopyWith(ReviewState value, $Res Function(ReviewState) _then) = _$ReviewStateCopyWithImpl;
@useResult
$Res call({
 int deckSize, List<WordCard> due, bool isFlipped
});




}
/// @nodoc
class _$ReviewStateCopyWithImpl<$Res>
    implements $ReviewStateCopyWith<$Res> {
  _$ReviewStateCopyWithImpl(this._self, this._then);

  final ReviewState _self;
  final $Res Function(ReviewState) _then;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deckSize = null,Object? due = null,Object? isFlipped = null,}) {
  return _then(_self.copyWith(
deckSize: null == deckSize ? _self.deckSize : deckSize // ignore: cast_nullable_to_non_nullable
as int,due: null == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as List<WordCard>,isFlipped: null == isFlipped ? _self.isFlipped : isFlipped // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewState].
extension ReviewStatePatterns on ReviewState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int deckSize,  List<WordCard> due,  bool isFlipped)?  initial,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.deckSize,_that.due,_that.isFlipped);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int deckSize,  List<WordCard> due,  bool isFlipped)  initial,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.deckSize,_that.due,_that.isFlipped);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int deckSize,  List<WordCard> due,  bool isFlipped)?  initial,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.deckSize,_that.due,_that.isFlipped);case _:
  return null;

}
}

}

/// @nodoc


class _Initial extends ReviewState {
  const _Initial({this.deckSize = 0, final  List<WordCard> due = const [], this.isFlipped = false}): _due = due,super._();
  

@override@JsonKey() final  int deckSize;
 final  List<WordCard> _due;
@override@JsonKey() List<WordCard> get due {
  if (_due is EqualUnmodifiableListView) return _due;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_due);
}

@override@JsonKey() final  bool isFlipped;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.deckSize, deckSize) || other.deckSize == deckSize)&&const DeepCollectionEquality().equals(other._due, _due)&&(identical(other.isFlipped, isFlipped) || other.isFlipped == isFlipped));
}


@override
int get hashCode => Object.hash(runtimeType,deckSize,const DeepCollectionEquality().hash(_due),isFlipped);

@override
String toString() {
  return 'ReviewState.initial(deckSize: $deckSize, due: $due, isFlipped: $isFlipped)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ReviewStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 int deckSize, List<WordCard> due, bool isFlipped
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deckSize = null,Object? due = null,Object? isFlipped = null,}) {
  return _then(_Initial(
deckSize: null == deckSize ? _self.deckSize : deckSize // ignore: cast_nullable_to_non_nullable
as int,due: null == due ? _self._due : due // ignore: cast_nullable_to_non_nullable
as List<WordCard>,isFlipped: null == isFlipped ? _self.isFlipped : isFlipped // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
