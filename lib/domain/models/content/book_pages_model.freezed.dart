// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'book_pages_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookPagesModel {

/// Same id as LessonModel.id.
@JsonKey(name: 'lessonID') int get lessonId;/// Folder in assets/books.
 String get book; List<int> get text; List<int> get key; List<int> get answers;
/// Create a copy of BookPagesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookPagesModelCopyWith<BookPagesModel> get copyWith => _$BookPagesModelCopyWithImpl<BookPagesModel>(this as BookPagesModel, _$identity);

  /// Serializes this BookPagesModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookPagesModel&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.book, book) || other.book == book)&&const DeepCollectionEquality().equals(other.text, text)&&const DeepCollectionEquality().equals(other.key, key)&&const DeepCollectionEquality().equals(other.answers, answers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lessonId,book,const DeepCollectionEquality().hash(text),const DeepCollectionEquality().hash(key),const DeepCollectionEquality().hash(answers));

@override
String toString() {
  return 'BookPagesModel(lessonId: $lessonId, book: $book, text: $text, key: $key, answers: $answers)';
}


}

/// @nodoc
abstract mixin class $BookPagesModelCopyWith<$Res>  {
  factory $BookPagesModelCopyWith(BookPagesModel value, $Res Function(BookPagesModel) _then) = _$BookPagesModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'lessonID') int lessonId, String book, List<int> text, List<int> key, List<int> answers
});




}
/// @nodoc
class _$BookPagesModelCopyWithImpl<$Res>
    implements $BookPagesModelCopyWith<$Res> {
  _$BookPagesModelCopyWithImpl(this._self, this._then);

  final BookPagesModel _self;
  final $Res Function(BookPagesModel) _then;

/// Create a copy of BookPagesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lessonId = null,Object? book = null,Object? text = null,Object? key = null,Object? answers = null,}) {
  return _then(_self.copyWith(
lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as int,book: null == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as List<int>,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as List<int>,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [BookPagesModel].
extension BookPagesModelPatterns on BookPagesModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookPagesModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookPagesModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookPagesModel value)  $default,){
final _that = this;
switch (_that) {
case _BookPagesModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookPagesModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookPagesModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'lessonID')  int lessonId,  String book,  List<int> text,  List<int> key,  List<int> answers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookPagesModel() when $default != null:
return $default(_that.lessonId,_that.book,_that.text,_that.key,_that.answers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'lessonID')  int lessonId,  String book,  List<int> text,  List<int> key,  List<int> answers)  $default,) {final _that = this;
switch (_that) {
case _BookPagesModel():
return $default(_that.lessonId,_that.book,_that.text,_that.key,_that.answers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'lessonID')  int lessonId,  String book,  List<int> text,  List<int> key,  List<int> answers)?  $default,) {final _that = this;
switch (_that) {
case _BookPagesModel() when $default != null:
return $default(_that.lessonId,_that.book,_that.text,_that.key,_that.answers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookPagesModel extends BookPagesModel {
  const _BookPagesModel({@JsonKey(name: 'lessonID') required this.lessonId, required this.book, final  List<int> text = const [], final  List<int> key = const [], final  List<int> answers = const []}): _text = text,_key = key,_answers = answers,super._();
  factory _BookPagesModel.fromJson(Map<String, dynamic> json) => _$BookPagesModelFromJson(json);

/// Same id as LessonModel.id.
@override@JsonKey(name: 'lessonID') final  int lessonId;
/// Folder in assets/books.
@override final  String book;
 final  List<int> _text;
@override@JsonKey() List<int> get text {
  if (_text is EqualUnmodifiableListView) return _text;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_text);
}

 final  List<int> _key;
@override@JsonKey() List<int> get key {
  if (_key is EqualUnmodifiableListView) return _key;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_key);
}

 final  List<int> _answers;
@override@JsonKey() List<int> get answers {
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_answers);
}


/// Create a copy of BookPagesModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookPagesModelCopyWith<_BookPagesModel> get copyWith => __$BookPagesModelCopyWithImpl<_BookPagesModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookPagesModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookPagesModel&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.book, book) || other.book == book)&&const DeepCollectionEquality().equals(other._text, _text)&&const DeepCollectionEquality().equals(other._key, _key)&&const DeepCollectionEquality().equals(other._answers, _answers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lessonId,book,const DeepCollectionEquality().hash(_text),const DeepCollectionEquality().hash(_key),const DeepCollectionEquality().hash(_answers));

@override
String toString() {
  return 'BookPagesModel(lessonId: $lessonId, book: $book, text: $text, key: $key, answers: $answers)';
}


}

/// @nodoc
abstract mixin class _$BookPagesModelCopyWith<$Res> implements $BookPagesModelCopyWith<$Res> {
  factory _$BookPagesModelCopyWith(_BookPagesModel value, $Res Function(_BookPagesModel) _then) = __$BookPagesModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'lessonID') int lessonId, String book, List<int> text, List<int> key, List<int> answers
});




}
/// @nodoc
class __$BookPagesModelCopyWithImpl<$Res>
    implements _$BookPagesModelCopyWith<$Res> {
  __$BookPagesModelCopyWithImpl(this._self, this._then);

  final _BookPagesModel _self;
  final $Res Function(_BookPagesModel) _then;

/// Create a copy of BookPagesModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lessonId = null,Object? book = null,Object? text = null,Object? key = null,Object? answers = null,}) {
  return _then(_BookPagesModel(
lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as int,book: null == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self._text : text // ignore: cast_nullable_to_non_nullable
as List<int>,key: null == key ? _self._key : key // ignore: cast_nullable_to_non_nullable
as List<int>,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
