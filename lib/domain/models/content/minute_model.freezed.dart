// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'minute_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MinuteModel {

/// 9001.. so its best score can be stored next to the lesson scores.
 int get id;/// 1 easiest, 3 hardest.
 int get level; String get title; String get topic; String get topicUz;/// One sentence each: spoken, highlighted and translated on its own.
 List<ExampleModel> get lines; List<QuizQuestionModel> get quiz;
/// Create a copy of MinuteModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MinuteModelCopyWith<MinuteModel> get copyWith => _$MinuteModelCopyWithImpl<MinuteModel>(this as MinuteModel, _$identity);

  /// Serializes this MinuteModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MinuteModel&&(identical(other.id, id) || other.id == id)&&(identical(other.level, level) || other.level == level)&&(identical(other.title, title) || other.title == title)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.topicUz, topicUz) || other.topicUz == topicUz)&&const DeepCollectionEquality().equals(other.lines, lines)&&const DeepCollectionEquality().equals(other.quiz, quiz));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,level,title,topic,topicUz,const DeepCollectionEquality().hash(lines),const DeepCollectionEquality().hash(quiz));

@override
String toString() {
  return 'MinuteModel(id: $id, level: $level, title: $title, topic: $topic, topicUz: $topicUz, lines: $lines, quiz: $quiz)';
}


}

/// @nodoc
abstract mixin class $MinuteModelCopyWith<$Res>  {
  factory $MinuteModelCopyWith(MinuteModel value, $Res Function(MinuteModel) _then) = _$MinuteModelCopyWithImpl;
@useResult
$Res call({
 int id, int level, String title, String topic, String topicUz, List<ExampleModel> lines, List<QuizQuestionModel> quiz
});




}
/// @nodoc
class _$MinuteModelCopyWithImpl<$Res>
    implements $MinuteModelCopyWith<$Res> {
  _$MinuteModelCopyWithImpl(this._self, this._then);

  final MinuteModel _self;
  final $Res Function(MinuteModel) _then;

/// Create a copy of MinuteModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? level = null,Object? title = null,Object? topic = null,Object? topicUz = null,Object? lines = null,Object? quiz = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,topicUz: null == topicUz ? _self.topicUz : topicUz // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<ExampleModel>,quiz: null == quiz ? _self.quiz : quiz // ignore: cast_nullable_to_non_nullable
as List<QuizQuestionModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [MinuteModel].
extension MinuteModelPatterns on MinuteModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MinuteModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MinuteModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MinuteModel value)  $default,){
final _that = this;
switch (_that) {
case _MinuteModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MinuteModel value)?  $default,){
final _that = this;
switch (_that) {
case _MinuteModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int level,  String title,  String topic,  String topicUz,  List<ExampleModel> lines,  List<QuizQuestionModel> quiz)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MinuteModel() when $default != null:
return $default(_that.id,_that.level,_that.title,_that.topic,_that.topicUz,_that.lines,_that.quiz);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int level,  String title,  String topic,  String topicUz,  List<ExampleModel> lines,  List<QuizQuestionModel> quiz)  $default,) {final _that = this;
switch (_that) {
case _MinuteModel():
return $default(_that.id,_that.level,_that.title,_that.topic,_that.topicUz,_that.lines,_that.quiz);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int level,  String title,  String topic,  String topicUz,  List<ExampleModel> lines,  List<QuizQuestionModel> quiz)?  $default,) {final _that = this;
switch (_that) {
case _MinuteModel() when $default != null:
return $default(_that.id,_that.level,_that.title,_that.topic,_that.topicUz,_that.lines,_that.quiz);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MinuteModel extends MinuteModel {
  const _MinuteModel({required this.id, required this.level, required this.title, required this.topic, required this.topicUz, required final  List<ExampleModel> lines, required final  List<QuizQuestionModel> quiz}): _lines = lines,_quiz = quiz,super._();
  factory _MinuteModel.fromJson(Map<String, dynamic> json) => _$MinuteModelFromJson(json);

/// 9001.. so its best score can be stored next to the lesson scores.
@override final  int id;
/// 1 easiest, 3 hardest.
@override final  int level;
@override final  String title;
@override final  String topic;
@override final  String topicUz;
/// One sentence each: spoken, highlighted and translated on its own.
 final  List<ExampleModel> _lines;
/// One sentence each: spoken, highlighted and translated on its own.
@override List<ExampleModel> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

 final  List<QuizQuestionModel> _quiz;
@override List<QuizQuestionModel> get quiz {
  if (_quiz is EqualUnmodifiableListView) return _quiz;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_quiz);
}


/// Create a copy of MinuteModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MinuteModelCopyWith<_MinuteModel> get copyWith => __$MinuteModelCopyWithImpl<_MinuteModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MinuteModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MinuteModel&&(identical(other.id, id) || other.id == id)&&(identical(other.level, level) || other.level == level)&&(identical(other.title, title) || other.title == title)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.topicUz, topicUz) || other.topicUz == topicUz)&&const DeepCollectionEquality().equals(other._lines, _lines)&&const DeepCollectionEquality().equals(other._quiz, _quiz));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,level,title,topic,topicUz,const DeepCollectionEquality().hash(_lines),const DeepCollectionEquality().hash(_quiz));

@override
String toString() {
  return 'MinuteModel(id: $id, level: $level, title: $title, topic: $topic, topicUz: $topicUz, lines: $lines, quiz: $quiz)';
}


}

/// @nodoc
abstract mixin class _$MinuteModelCopyWith<$Res> implements $MinuteModelCopyWith<$Res> {
  factory _$MinuteModelCopyWith(_MinuteModel value, $Res Function(_MinuteModel) _then) = __$MinuteModelCopyWithImpl;
@override @useResult
$Res call({
 int id, int level, String title, String topic, String topicUz, List<ExampleModel> lines, List<QuizQuestionModel> quiz
});




}
/// @nodoc
class __$MinuteModelCopyWithImpl<$Res>
    implements _$MinuteModelCopyWith<$Res> {
  __$MinuteModelCopyWithImpl(this._self, this._then);

  final _MinuteModel _self;
  final $Res Function(_MinuteModel) _then;

/// Create a copy of MinuteModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? level = null,Object? title = null,Object? topic = null,Object? topicUz = null,Object? lines = null,Object? quiz = null,}) {
  return _then(_MinuteModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,topicUz: null == topicUz ? _self.topicUz : topicUz // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<ExampleModel>,quiz: null == quiz ? _self._quiz : quiz // ignore: cast_nullable_to_non_nullable
as List<QuizQuestionModel>,
  ));
}


}

// dart format on
