// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Question {

@JsonKey(name: 'question_id') int get questionId;@JsonKey(name: 'question_text') String get questionText; String? get image;@JsonKey(name: 'question_type') String get questionType; String get difficulty;@JsonKey(name: 'option_a') String? get optionA;@JsonKey(name: 'option_b') String? get optionB;@JsonKey(name: 'option_c') String? get optionC;@JsonKey(name: 'option_d') String? get optionD;
/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionCopyWith<Question> get copyWith => _$QuestionCopyWithImpl<Question>(this as Question, _$identity);

  /// Serializes this Question to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Question&&(identical(other.questionId, questionId) || other.questionId == questionId)&&(identical(other.questionText, questionText) || other.questionText == questionText)&&(identical(other.image, image) || other.image == image)&&(identical(other.questionType, questionType) || other.questionType == questionType)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.optionA, optionA) || other.optionA == optionA)&&(identical(other.optionB, optionB) || other.optionB == optionB)&&(identical(other.optionC, optionC) || other.optionC == optionC)&&(identical(other.optionD, optionD) || other.optionD == optionD));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionId,questionText,image,questionType,difficulty,optionA,optionB,optionC,optionD);

@override
String toString() {
  return 'Question(questionId: $questionId, questionText: $questionText, image: $image, questionType: $questionType, difficulty: $difficulty, optionA: $optionA, optionB: $optionB, optionC: $optionC, optionD: $optionD)';
}


}

/// @nodoc
abstract mixin class $QuestionCopyWith<$Res>  {
  factory $QuestionCopyWith(Question value, $Res Function(Question) _then) = _$QuestionCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'question_id') int questionId,@JsonKey(name: 'question_text') String questionText, String? image,@JsonKey(name: 'question_type') String questionType, String difficulty,@JsonKey(name: 'option_a') String? optionA,@JsonKey(name: 'option_b') String? optionB,@JsonKey(name: 'option_c') String? optionC,@JsonKey(name: 'option_d') String? optionD
});




}
/// @nodoc
class _$QuestionCopyWithImpl<$Res>
    implements $QuestionCopyWith<$Res> {
  _$QuestionCopyWithImpl(this._self, this._then);

  final Question _self;
  final $Res Function(Question) _then;

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionId = null,Object? questionText = null,Object? image = freezed,Object? questionType = null,Object? difficulty = null,Object? optionA = freezed,Object? optionB = freezed,Object? optionC = freezed,Object? optionD = freezed,}) {
  return _then(_self.copyWith(
questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as int,questionText: null == questionText ? _self.questionText : questionText // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,questionType: null == questionType ? _self.questionType : questionType // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,optionA: freezed == optionA ? _self.optionA : optionA // ignore: cast_nullable_to_non_nullable
as String?,optionB: freezed == optionB ? _self.optionB : optionB // ignore: cast_nullable_to_non_nullable
as String?,optionC: freezed == optionC ? _self.optionC : optionC // ignore: cast_nullable_to_non_nullable
as String?,optionD: freezed == optionD ? _self.optionD : optionD // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Question].
extension QuestionPatterns on Question {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Question value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Question() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Question value)  $default,){
final _that = this;
switch (_that) {
case _Question():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Question value)?  $default,){
final _that = this;
switch (_that) {
case _Question() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'question_id')  int questionId, @JsonKey(name: 'question_text')  String questionText,  String? image, @JsonKey(name: 'question_type')  String questionType,  String difficulty, @JsonKey(name: 'option_a')  String? optionA, @JsonKey(name: 'option_b')  String? optionB, @JsonKey(name: 'option_c')  String? optionC, @JsonKey(name: 'option_d')  String? optionD)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Question() when $default != null:
return $default(_that.questionId,_that.questionText,_that.image,_that.questionType,_that.difficulty,_that.optionA,_that.optionB,_that.optionC,_that.optionD);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'question_id')  int questionId, @JsonKey(name: 'question_text')  String questionText,  String? image, @JsonKey(name: 'question_type')  String questionType,  String difficulty, @JsonKey(name: 'option_a')  String? optionA, @JsonKey(name: 'option_b')  String? optionB, @JsonKey(name: 'option_c')  String? optionC, @JsonKey(name: 'option_d')  String? optionD)  $default,) {final _that = this;
switch (_that) {
case _Question():
return $default(_that.questionId,_that.questionText,_that.image,_that.questionType,_that.difficulty,_that.optionA,_that.optionB,_that.optionC,_that.optionD);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'question_id')  int questionId, @JsonKey(name: 'question_text')  String questionText,  String? image, @JsonKey(name: 'question_type')  String questionType,  String difficulty, @JsonKey(name: 'option_a')  String? optionA, @JsonKey(name: 'option_b')  String? optionB, @JsonKey(name: 'option_c')  String? optionC, @JsonKey(name: 'option_d')  String? optionD)?  $default,) {final _that = this;
switch (_that) {
case _Question() when $default != null:
return $default(_that.questionId,_that.questionText,_that.image,_that.questionType,_that.difficulty,_that.optionA,_that.optionB,_that.optionC,_that.optionD);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Question implements Question {
  const _Question({@JsonKey(name: 'question_id') required this.questionId, @JsonKey(name: 'question_text') required this.questionText, this.image, @JsonKey(name: 'question_type') required this.questionType, required this.difficulty, @JsonKey(name: 'option_a') this.optionA, @JsonKey(name: 'option_b') this.optionB, @JsonKey(name: 'option_c') this.optionC, @JsonKey(name: 'option_d') this.optionD});
  factory _Question.fromJson(Map<String, dynamic> json) => _$QuestionFromJson(json);

@override@JsonKey(name: 'question_id') final  int questionId;
@override@JsonKey(name: 'question_text') final  String questionText;
@override final  String? image;
@override@JsonKey(name: 'question_type') final  String questionType;
@override final  String difficulty;
@override@JsonKey(name: 'option_a') final  String? optionA;
@override@JsonKey(name: 'option_b') final  String? optionB;
@override@JsonKey(name: 'option_c') final  String? optionC;
@override@JsonKey(name: 'option_d') final  String? optionD;

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionCopyWith<_Question> get copyWith => __$QuestionCopyWithImpl<_Question>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Question&&(identical(other.questionId, questionId) || other.questionId == questionId)&&(identical(other.questionText, questionText) || other.questionText == questionText)&&(identical(other.image, image) || other.image == image)&&(identical(other.questionType, questionType) || other.questionType == questionType)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.optionA, optionA) || other.optionA == optionA)&&(identical(other.optionB, optionB) || other.optionB == optionB)&&(identical(other.optionC, optionC) || other.optionC == optionC)&&(identical(other.optionD, optionD) || other.optionD == optionD));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionId,questionText,image,questionType,difficulty,optionA,optionB,optionC,optionD);

@override
String toString() {
  return 'Question(questionId: $questionId, questionText: $questionText, image: $image, questionType: $questionType, difficulty: $difficulty, optionA: $optionA, optionB: $optionB, optionC: $optionC, optionD: $optionD)';
}


}

/// @nodoc
abstract mixin class _$QuestionCopyWith<$Res> implements $QuestionCopyWith<$Res> {
  factory _$QuestionCopyWith(_Question value, $Res Function(_Question) _then) = __$QuestionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'question_id') int questionId,@JsonKey(name: 'question_text') String questionText, String? image,@JsonKey(name: 'question_type') String questionType, String difficulty,@JsonKey(name: 'option_a') String? optionA,@JsonKey(name: 'option_b') String? optionB,@JsonKey(name: 'option_c') String? optionC,@JsonKey(name: 'option_d') String? optionD
});




}
/// @nodoc
class __$QuestionCopyWithImpl<$Res>
    implements _$QuestionCopyWith<$Res> {
  __$QuestionCopyWithImpl(this._self, this._then);

  final _Question _self;
  final $Res Function(_Question) _then;

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionId = null,Object? questionText = null,Object? image = freezed,Object? questionType = null,Object? difficulty = null,Object? optionA = freezed,Object? optionB = freezed,Object? optionC = freezed,Object? optionD = freezed,}) {
  return _then(_Question(
questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as int,questionText: null == questionText ? _self.questionText : questionText // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,questionType: null == questionType ? _self.questionType : questionType // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,optionA: freezed == optionA ? _self.optionA : optionA // ignore: cast_nullable_to_non_nullable
as String?,optionB: freezed == optionB ? _self.optionB : optionB // ignore: cast_nullable_to_non_nullable
as String?,optionC: freezed == optionC ? _self.optionC : optionC // ignore: cast_nullable_to_non_nullable
as String?,optionD: freezed == optionD ? _self.optionD : optionD // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
