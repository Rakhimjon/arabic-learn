// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LessonModel {

/// Madinah N: N*100+1.., Bayna Yadayk N: N*1000+1..
 int get id;/// Arabic title, e.g. هٰذَا
 String get title;/// English topic, e.g. "This is…"
 String get topic; String get explanation;/// Uzbek (Latin) topic and explanation; English is shown when missing.
 String? get topicUz; String? get explanationUz; List<WordModel> get words; List<ExampleModel> get examples;/// Sentences made of two short ones (see [ExampleModel.parts]).
 List<ExampleModel> get joins; List<QuizQuestionModel> get quiz;
/// Create a copy of LessonModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonModelCopyWith<LessonModel> get copyWith => _$LessonModelCopyWithImpl<LessonModel>(this as LessonModel, _$identity);

  /// Serializes this LessonModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.topicUz, topicUz) || other.topicUz == topicUz)&&(identical(other.explanationUz, explanationUz) || other.explanationUz == explanationUz)&&const DeepCollectionEquality().equals(other.words, words)&&const DeepCollectionEquality().equals(other.examples, examples)&&const DeepCollectionEquality().equals(other.joins, joins)&&const DeepCollectionEquality().equals(other.quiz, quiz));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,topic,explanation,topicUz,explanationUz,const DeepCollectionEquality().hash(words),const DeepCollectionEquality().hash(examples),const DeepCollectionEquality().hash(joins),const DeepCollectionEquality().hash(quiz));

@override
String toString() {
  return 'LessonModel(id: $id, title: $title, topic: $topic, explanation: $explanation, topicUz: $topicUz, explanationUz: $explanationUz, words: $words, examples: $examples, joins: $joins, quiz: $quiz)';
}


}

/// @nodoc
abstract mixin class $LessonModelCopyWith<$Res>  {
  factory $LessonModelCopyWith(LessonModel value, $Res Function(LessonModel) _then) = _$LessonModelCopyWithImpl;
@useResult
$Res call({
 int id, String title, String topic, String explanation, String? topicUz, String? explanationUz, List<WordModel> words, List<ExampleModel> examples, List<ExampleModel> joins, List<QuizQuestionModel> quiz
});




}
/// @nodoc
class _$LessonModelCopyWithImpl<$Res>
    implements $LessonModelCopyWith<$Res> {
  _$LessonModelCopyWithImpl(this._self, this._then);

  final LessonModel _self;
  final $Res Function(LessonModel) _then;

/// Create a copy of LessonModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? topic = null,Object? explanation = null,Object? topicUz = freezed,Object? explanationUz = freezed,Object? words = null,Object? examples = null,Object? joins = null,Object? quiz = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,topicUz: freezed == topicUz ? _self.topicUz : topicUz // ignore: cast_nullable_to_non_nullable
as String?,explanationUz: freezed == explanationUz ? _self.explanationUz : explanationUz // ignore: cast_nullable_to_non_nullable
as String?,words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as List<WordModel>,examples: null == examples ? _self.examples : examples // ignore: cast_nullable_to_non_nullable
as List<ExampleModel>,joins: null == joins ? _self.joins : joins // ignore: cast_nullable_to_non_nullable
as List<ExampleModel>,quiz: null == quiz ? _self.quiz : quiz // ignore: cast_nullable_to_non_nullable
as List<QuizQuestionModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [LessonModel].
extension LessonModelPatterns on LessonModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LessonModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LessonModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LessonModel value)  $default,){
final _that = this;
switch (_that) {
case _LessonModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LessonModel value)?  $default,){
final _that = this;
switch (_that) {
case _LessonModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String topic,  String explanation,  String? topicUz,  String? explanationUz,  List<WordModel> words,  List<ExampleModel> examples,  List<ExampleModel> joins,  List<QuizQuestionModel> quiz)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonModel() when $default != null:
return $default(_that.id,_that.title,_that.topic,_that.explanation,_that.topicUz,_that.explanationUz,_that.words,_that.examples,_that.joins,_that.quiz);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String topic,  String explanation,  String? topicUz,  String? explanationUz,  List<WordModel> words,  List<ExampleModel> examples,  List<ExampleModel> joins,  List<QuizQuestionModel> quiz)  $default,) {final _that = this;
switch (_that) {
case _LessonModel():
return $default(_that.id,_that.title,_that.topic,_that.explanation,_that.topicUz,_that.explanationUz,_that.words,_that.examples,_that.joins,_that.quiz);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String topic,  String explanation,  String? topicUz,  String? explanationUz,  List<WordModel> words,  List<ExampleModel> examples,  List<ExampleModel> joins,  List<QuizQuestionModel> quiz)?  $default,) {final _that = this;
switch (_that) {
case _LessonModel() when $default != null:
return $default(_that.id,_that.title,_that.topic,_that.explanation,_that.topicUz,_that.explanationUz,_that.words,_that.examples,_that.joins,_that.quiz);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LessonModel extends LessonModel {
  const _LessonModel({required this.id, required this.title, required this.topic, required this.explanation, this.topicUz, this.explanationUz, final  List<WordModel> words = const [], final  List<ExampleModel> examples = const [], final  List<ExampleModel> joins = const [], final  List<QuizQuestionModel> quiz = const []}): _words = words,_examples = examples,_joins = joins,_quiz = quiz,super._();
  factory _LessonModel.fromJson(Map<String, dynamic> json) => _$LessonModelFromJson(json);

/// Madinah N: N*100+1.., Bayna Yadayk N: N*1000+1..
@override final  int id;
/// Arabic title, e.g. هٰذَا
@override final  String title;
/// English topic, e.g. "This is…"
@override final  String topic;
@override final  String explanation;
/// Uzbek (Latin) topic and explanation; English is shown when missing.
@override final  String? topicUz;
@override final  String? explanationUz;
 final  List<WordModel> _words;
@override@JsonKey() List<WordModel> get words {
  if (_words is EqualUnmodifiableListView) return _words;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_words);
}

 final  List<ExampleModel> _examples;
@override@JsonKey() List<ExampleModel> get examples {
  if (_examples is EqualUnmodifiableListView) return _examples;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_examples);
}

/// Sentences made of two short ones (see [ExampleModel.parts]).
 final  List<ExampleModel> _joins;
/// Sentences made of two short ones (see [ExampleModel.parts]).
@override@JsonKey() List<ExampleModel> get joins {
  if (_joins is EqualUnmodifiableListView) return _joins;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_joins);
}

 final  List<QuizQuestionModel> _quiz;
@override@JsonKey() List<QuizQuestionModel> get quiz {
  if (_quiz is EqualUnmodifiableListView) return _quiz;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_quiz);
}


/// Create a copy of LessonModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonModelCopyWith<_LessonModel> get copyWith => __$LessonModelCopyWithImpl<_LessonModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LessonModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.topicUz, topicUz) || other.topicUz == topicUz)&&(identical(other.explanationUz, explanationUz) || other.explanationUz == explanationUz)&&const DeepCollectionEquality().equals(other._words, _words)&&const DeepCollectionEquality().equals(other._examples, _examples)&&const DeepCollectionEquality().equals(other._joins, _joins)&&const DeepCollectionEquality().equals(other._quiz, _quiz));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,topic,explanation,topicUz,explanationUz,const DeepCollectionEquality().hash(_words),const DeepCollectionEquality().hash(_examples),const DeepCollectionEquality().hash(_joins),const DeepCollectionEquality().hash(_quiz));

@override
String toString() {
  return 'LessonModel(id: $id, title: $title, topic: $topic, explanation: $explanation, topicUz: $topicUz, explanationUz: $explanationUz, words: $words, examples: $examples, joins: $joins, quiz: $quiz)';
}


}

/// @nodoc
abstract mixin class _$LessonModelCopyWith<$Res> implements $LessonModelCopyWith<$Res> {
  factory _$LessonModelCopyWith(_LessonModel value, $Res Function(_LessonModel) _then) = __$LessonModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String topic, String explanation, String? topicUz, String? explanationUz, List<WordModel> words, List<ExampleModel> examples, List<ExampleModel> joins, List<QuizQuestionModel> quiz
});




}
/// @nodoc
class __$LessonModelCopyWithImpl<$Res>
    implements _$LessonModelCopyWith<$Res> {
  __$LessonModelCopyWithImpl(this._self, this._then);

  final _LessonModel _self;
  final $Res Function(_LessonModel) _then;

/// Create a copy of LessonModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? topic = null,Object? explanation = null,Object? topicUz = freezed,Object? explanationUz = freezed,Object? words = null,Object? examples = null,Object? joins = null,Object? quiz = null,}) {
  return _then(_LessonModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,topicUz: freezed == topicUz ? _self.topicUz : topicUz // ignore: cast_nullable_to_non_nullable
as String?,explanationUz: freezed == explanationUz ? _self.explanationUz : explanationUz // ignore: cast_nullable_to_non_nullable
as String?,words: null == words ? _self._words : words // ignore: cast_nullable_to_non_nullable
as List<WordModel>,examples: null == examples ? _self._examples : examples // ignore: cast_nullable_to_non_nullable
as List<ExampleModel>,joins: null == joins ? _self._joins : joins // ignore: cast_nullable_to_non_nullable
as List<ExampleModel>,quiz: null == quiz ? _self._quiz : quiz // ignore: cast_nullable_to_non_nullable
as List<QuizQuestionModel>,
  ));
}


}


/// @nodoc
mixin _$WordModel {

 String get arabic; String get english; String? get uzbek;/// Plural in Arabic, e.g. بُيُوتٌ for بَيْتٌ; null when not given.
 String? get plural;/// Picture in assets/images/words, without ".svg"; null when none.
 String? get image;
/// Create a copy of WordModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WordModelCopyWith<WordModel> get copyWith => _$WordModelCopyWithImpl<WordModel>(this as WordModel, _$identity);

  /// Serializes this WordModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WordModel&&(identical(other.arabic, arabic) || other.arabic == arabic)&&(identical(other.english, english) || other.english == english)&&(identical(other.uzbek, uzbek) || other.uzbek == uzbek)&&(identical(other.plural, plural) || other.plural == plural)&&(identical(other.image, image) || other.image == image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,arabic,english,uzbek,plural,image);

@override
String toString() {
  return 'WordModel(arabic: $arabic, english: $english, uzbek: $uzbek, plural: $plural, image: $image)';
}


}

/// @nodoc
abstract mixin class $WordModelCopyWith<$Res>  {
  factory $WordModelCopyWith(WordModel value, $Res Function(WordModel) _then) = _$WordModelCopyWithImpl;
@useResult
$Res call({
 String arabic, String english, String? uzbek, String? plural, String? image
});




}
/// @nodoc
class _$WordModelCopyWithImpl<$Res>
    implements $WordModelCopyWith<$Res> {
  _$WordModelCopyWithImpl(this._self, this._then);

  final WordModel _self;
  final $Res Function(WordModel) _then;

/// Create a copy of WordModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? arabic = null,Object? english = null,Object? uzbek = freezed,Object? plural = freezed,Object? image = freezed,}) {
  return _then(_self.copyWith(
arabic: null == arabic ? _self.arabic : arabic // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,uzbek: freezed == uzbek ? _self.uzbek : uzbek // ignore: cast_nullable_to_non_nullable
as String?,plural: freezed == plural ? _self.plural : plural // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WordModel].
extension WordModelPatterns on WordModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WordModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WordModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WordModel value)  $default,){
final _that = this;
switch (_that) {
case _WordModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WordModel value)?  $default,){
final _that = this;
switch (_that) {
case _WordModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String arabic,  String english,  String? uzbek,  String? plural,  String? image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WordModel() when $default != null:
return $default(_that.arabic,_that.english,_that.uzbek,_that.plural,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String arabic,  String english,  String? uzbek,  String? plural,  String? image)  $default,) {final _that = this;
switch (_that) {
case _WordModel():
return $default(_that.arabic,_that.english,_that.uzbek,_that.plural,_that.image);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String arabic,  String english,  String? uzbek,  String? plural,  String? image)?  $default,) {final _that = this;
switch (_that) {
case _WordModel() when $default != null:
return $default(_that.arabic,_that.english,_that.uzbek,_that.plural,_that.image);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WordModel extends WordModel {
  const _WordModel({required this.arabic, required this.english, this.uzbek, this.plural, this.image}): super._();
  factory _WordModel.fromJson(Map<String, dynamic> json) => _$WordModelFromJson(json);

@override final  String arabic;
@override final  String english;
@override final  String? uzbek;
/// Plural in Arabic, e.g. بُيُوتٌ for بَيْتٌ; null when not given.
@override final  String? plural;
/// Picture in assets/images/words, without ".svg"; null when none.
@override final  String? image;

/// Create a copy of WordModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WordModelCopyWith<_WordModel> get copyWith => __$WordModelCopyWithImpl<_WordModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WordModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordModel&&(identical(other.arabic, arabic) || other.arabic == arabic)&&(identical(other.english, english) || other.english == english)&&(identical(other.uzbek, uzbek) || other.uzbek == uzbek)&&(identical(other.plural, plural) || other.plural == plural)&&(identical(other.image, image) || other.image == image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,arabic,english,uzbek,plural,image);

@override
String toString() {
  return 'WordModel(arabic: $arabic, english: $english, uzbek: $uzbek, plural: $plural, image: $image)';
}


}

/// @nodoc
abstract mixin class _$WordModelCopyWith<$Res> implements $WordModelCopyWith<$Res> {
  factory _$WordModelCopyWith(_WordModel value, $Res Function(_WordModel) _then) = __$WordModelCopyWithImpl;
@override @useResult
$Res call({
 String arabic, String english, String? uzbek, String? plural, String? image
});




}
/// @nodoc
class __$WordModelCopyWithImpl<$Res>
    implements _$WordModelCopyWith<$Res> {
  __$WordModelCopyWithImpl(this._self, this._then);

  final _WordModel _self;
  final $Res Function(_WordModel) _then;

/// Create a copy of WordModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? arabic = null,Object? english = null,Object? uzbek = freezed,Object? plural = freezed,Object? image = freezed,}) {
  return _then(_WordModel(
arabic: null == arabic ? _self.arabic : arabic // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,uzbek: freezed == uzbek ? _self.uzbek : uzbek // ignore: cast_nullable_to_non_nullable
as String?,plural: freezed == plural ? _self.plural : plural // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ExampleModel {

 String get arabic; String get english; String? get uzbek;/// The two sentences that [arabic] joins; empty for a plain example.
 List<String> get parts;
/// Create a copy of ExampleModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExampleModelCopyWith<ExampleModel> get copyWith => _$ExampleModelCopyWithImpl<ExampleModel>(this as ExampleModel, _$identity);

  /// Serializes this ExampleModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExampleModel&&(identical(other.arabic, arabic) || other.arabic == arabic)&&(identical(other.english, english) || other.english == english)&&(identical(other.uzbek, uzbek) || other.uzbek == uzbek)&&const DeepCollectionEquality().equals(other.parts, parts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,arabic,english,uzbek,const DeepCollectionEquality().hash(parts));

@override
String toString() {
  return 'ExampleModel(arabic: $arabic, english: $english, uzbek: $uzbek, parts: $parts)';
}


}

/// @nodoc
abstract mixin class $ExampleModelCopyWith<$Res>  {
  factory $ExampleModelCopyWith(ExampleModel value, $Res Function(ExampleModel) _then) = _$ExampleModelCopyWithImpl;
@useResult
$Res call({
 String arabic, String english, String? uzbek, List<String> parts
});




}
/// @nodoc
class _$ExampleModelCopyWithImpl<$Res>
    implements $ExampleModelCopyWith<$Res> {
  _$ExampleModelCopyWithImpl(this._self, this._then);

  final ExampleModel _self;
  final $Res Function(ExampleModel) _then;

/// Create a copy of ExampleModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? arabic = null,Object? english = null,Object? uzbek = freezed,Object? parts = null,}) {
  return _then(_self.copyWith(
arabic: null == arabic ? _self.arabic : arabic // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,uzbek: freezed == uzbek ? _self.uzbek : uzbek // ignore: cast_nullable_to_non_nullable
as String?,parts: null == parts ? _self.parts : parts // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExampleModel].
extension ExampleModelPatterns on ExampleModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExampleModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExampleModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExampleModel value)  $default,){
final _that = this;
switch (_that) {
case _ExampleModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExampleModel value)?  $default,){
final _that = this;
switch (_that) {
case _ExampleModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String arabic,  String english,  String? uzbek,  List<String> parts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExampleModel() when $default != null:
return $default(_that.arabic,_that.english,_that.uzbek,_that.parts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String arabic,  String english,  String? uzbek,  List<String> parts)  $default,) {final _that = this;
switch (_that) {
case _ExampleModel():
return $default(_that.arabic,_that.english,_that.uzbek,_that.parts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String arabic,  String english,  String? uzbek,  List<String> parts)?  $default,) {final _that = this;
switch (_that) {
case _ExampleModel() when $default != null:
return $default(_that.arabic,_that.english,_that.uzbek,_that.parts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExampleModel extends ExampleModel {
  const _ExampleModel({required this.arabic, required this.english, this.uzbek, final  List<String> parts = const []}): _parts = parts,super._();
  factory _ExampleModel.fromJson(Map<String, dynamic> json) => _$ExampleModelFromJson(json);

@override final  String arabic;
@override final  String english;
@override final  String? uzbek;
/// The two sentences that [arabic] joins; empty for a plain example.
 final  List<String> _parts;
/// The two sentences that [arabic] joins; empty for a plain example.
@override@JsonKey() List<String> get parts {
  if (_parts is EqualUnmodifiableListView) return _parts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parts);
}


/// Create a copy of ExampleModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExampleModelCopyWith<_ExampleModel> get copyWith => __$ExampleModelCopyWithImpl<_ExampleModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExampleModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExampleModel&&(identical(other.arabic, arabic) || other.arabic == arabic)&&(identical(other.english, english) || other.english == english)&&(identical(other.uzbek, uzbek) || other.uzbek == uzbek)&&const DeepCollectionEquality().equals(other._parts, _parts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,arabic,english,uzbek,const DeepCollectionEquality().hash(_parts));

@override
String toString() {
  return 'ExampleModel(arabic: $arabic, english: $english, uzbek: $uzbek, parts: $parts)';
}


}

/// @nodoc
abstract mixin class _$ExampleModelCopyWith<$Res> implements $ExampleModelCopyWith<$Res> {
  factory _$ExampleModelCopyWith(_ExampleModel value, $Res Function(_ExampleModel) _then) = __$ExampleModelCopyWithImpl;
@override @useResult
$Res call({
 String arabic, String english, String? uzbek, List<String> parts
});




}
/// @nodoc
class __$ExampleModelCopyWithImpl<$Res>
    implements _$ExampleModelCopyWith<$Res> {
  __$ExampleModelCopyWithImpl(this._self, this._then);

  final _ExampleModel _self;
  final $Res Function(_ExampleModel) _then;

/// Create a copy of ExampleModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? arabic = null,Object? english = null,Object? uzbek = freezed,Object? parts = null,}) {
  return _then(_ExampleModel(
arabic: null == arabic ? _self.arabic : arabic // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,uzbek: freezed == uzbek ? _self.uzbek : uzbek // ignore: cast_nullable_to_non_nullable
as String?,parts: null == parts ? _self._parts : parts // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$QuizQuestionModel {

 String get question; String? get arabic; List<String> get options; int get answerIndex;/// Uzbek question and options. In Uzbek the question is asked only when
/// questionUz is set; options fall back to [options] (often Arabic).
 String? get questionUz; List<String>? get optionsUz;
/// Create a copy of QuizQuestionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizQuestionModelCopyWith<QuizQuestionModel> get copyWith => _$QuizQuestionModelCopyWithImpl<QuizQuestionModel>(this as QuizQuestionModel, _$identity);

  /// Serializes this QuizQuestionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizQuestionModel&&(identical(other.question, question) || other.question == question)&&(identical(other.arabic, arabic) || other.arabic == arabic)&&const DeepCollectionEquality().equals(other.options, options)&&(identical(other.answerIndex, answerIndex) || other.answerIndex == answerIndex)&&(identical(other.questionUz, questionUz) || other.questionUz == questionUz)&&const DeepCollectionEquality().equals(other.optionsUz, optionsUz));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,question,arabic,const DeepCollectionEquality().hash(options),answerIndex,questionUz,const DeepCollectionEquality().hash(optionsUz));

@override
String toString() {
  return 'QuizQuestionModel(question: $question, arabic: $arabic, options: $options, answerIndex: $answerIndex, questionUz: $questionUz, optionsUz: $optionsUz)';
}


}

/// @nodoc
abstract mixin class $QuizQuestionModelCopyWith<$Res>  {
  factory $QuizQuestionModelCopyWith(QuizQuestionModel value, $Res Function(QuizQuestionModel) _then) = _$QuizQuestionModelCopyWithImpl;
@useResult
$Res call({
 String question, String? arabic, List<String> options, int answerIndex, String? questionUz, List<String>? optionsUz
});




}
/// @nodoc
class _$QuizQuestionModelCopyWithImpl<$Res>
    implements $QuizQuestionModelCopyWith<$Res> {
  _$QuizQuestionModelCopyWithImpl(this._self, this._then);

  final QuizQuestionModel _self;
  final $Res Function(QuizQuestionModel) _then;

/// Create a copy of QuizQuestionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? question = null,Object? arabic = freezed,Object? options = null,Object? answerIndex = null,Object? questionUz = freezed,Object? optionsUz = freezed,}) {
  return _then(_self.copyWith(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,arabic: freezed == arabic ? _self.arabic : arabic // ignore: cast_nullable_to_non_nullable
as String?,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<String>,answerIndex: null == answerIndex ? _self.answerIndex : answerIndex // ignore: cast_nullable_to_non_nullable
as int,questionUz: freezed == questionUz ? _self.questionUz : questionUz // ignore: cast_nullable_to_non_nullable
as String?,optionsUz: freezed == optionsUz ? _self.optionsUz : optionsUz // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuizQuestionModel].
extension QuizQuestionModelPatterns on QuizQuestionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuizQuestionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuizQuestionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuizQuestionModel value)  $default,){
final _that = this;
switch (_that) {
case _QuizQuestionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuizQuestionModel value)?  $default,){
final _that = this;
switch (_that) {
case _QuizQuestionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String question,  String? arabic,  List<String> options,  int answerIndex,  String? questionUz,  List<String>? optionsUz)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuizQuestionModel() when $default != null:
return $default(_that.question,_that.arabic,_that.options,_that.answerIndex,_that.questionUz,_that.optionsUz);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String question,  String? arabic,  List<String> options,  int answerIndex,  String? questionUz,  List<String>? optionsUz)  $default,) {final _that = this;
switch (_that) {
case _QuizQuestionModel():
return $default(_that.question,_that.arabic,_that.options,_that.answerIndex,_that.questionUz,_that.optionsUz);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String question,  String? arabic,  List<String> options,  int answerIndex,  String? questionUz,  List<String>? optionsUz)?  $default,) {final _that = this;
switch (_that) {
case _QuizQuestionModel() when $default != null:
return $default(_that.question,_that.arabic,_that.options,_that.answerIndex,_that.questionUz,_that.optionsUz);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuizQuestionModel implements QuizQuestionModel {
  const _QuizQuestionModel({required this.question, this.arabic, required final  List<String> options, required this.answerIndex, this.questionUz, final  List<String>? optionsUz}): _options = options,_optionsUz = optionsUz;
  factory _QuizQuestionModel.fromJson(Map<String, dynamic> json) => _$QuizQuestionModelFromJson(json);

@override final  String question;
@override final  String? arabic;
 final  List<String> _options;
@override List<String> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

@override final  int answerIndex;
/// Uzbek question and options. In Uzbek the question is asked only when
/// questionUz is set; options fall back to [options] (often Arabic).
@override final  String? questionUz;
 final  List<String>? _optionsUz;
@override List<String>? get optionsUz {
  final value = _optionsUz;
  if (value == null) return null;
  if (_optionsUz is EqualUnmodifiableListView) return _optionsUz;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of QuizQuestionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuizQuestionModelCopyWith<_QuizQuestionModel> get copyWith => __$QuizQuestionModelCopyWithImpl<_QuizQuestionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuizQuestionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuizQuestionModel&&(identical(other.question, question) || other.question == question)&&(identical(other.arabic, arabic) || other.arabic == arabic)&&const DeepCollectionEquality().equals(other._options, _options)&&(identical(other.answerIndex, answerIndex) || other.answerIndex == answerIndex)&&(identical(other.questionUz, questionUz) || other.questionUz == questionUz)&&const DeepCollectionEquality().equals(other._optionsUz, _optionsUz));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,question,arabic,const DeepCollectionEquality().hash(_options),answerIndex,questionUz,const DeepCollectionEquality().hash(_optionsUz));

@override
String toString() {
  return 'QuizQuestionModel(question: $question, arabic: $arabic, options: $options, answerIndex: $answerIndex, questionUz: $questionUz, optionsUz: $optionsUz)';
}


}

/// @nodoc
abstract mixin class _$QuizQuestionModelCopyWith<$Res> implements $QuizQuestionModelCopyWith<$Res> {
  factory _$QuizQuestionModelCopyWith(_QuizQuestionModel value, $Res Function(_QuizQuestionModel) _then) = __$QuizQuestionModelCopyWithImpl;
@override @useResult
$Res call({
 String question, String? arabic, List<String> options, int answerIndex, String? questionUz, List<String>? optionsUz
});




}
/// @nodoc
class __$QuizQuestionModelCopyWithImpl<$Res>
    implements _$QuizQuestionModelCopyWith<$Res> {
  __$QuizQuestionModelCopyWithImpl(this._self, this._then);

  final _QuizQuestionModel _self;
  final $Res Function(_QuizQuestionModel) _then;

/// Create a copy of QuizQuestionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? question = null,Object? arabic = freezed,Object? options = null,Object? answerIndex = null,Object? questionUz = freezed,Object? optionsUz = freezed,}) {
  return _then(_QuizQuestionModel(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,arabic: freezed == arabic ? _self.arabic : arabic // ignore: cast_nullable_to_non_nullable
as String?,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>,answerIndex: null == answerIndex ? _self.answerIndex : answerIndex // ignore: cast_nullable_to_non_nullable
as int,questionUz: freezed == questionUz ? _self.questionUz : questionUz // ignore: cast_nullable_to_non_nullable
as String?,optionsUz: freezed == optionsUz ? _self._optionsUz : optionsUz // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}

// dart format on
