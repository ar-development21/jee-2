// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Question _$QuestionFromJson(Map<String, dynamic> json) => _Question(
  questionId: (json['question_id'] as num).toInt(),
  questionText: json['question_text'] as String,
  image: json['image'] as String?,
  questionType: json['question_type'] as String,
  difficulty: json['difficulty'] as String,
  optionA: json['option_a'] as String?,
  optionB: json['option_b'] as String?,
  optionC: json['option_c'] as String?,
  optionD: json['option_d'] as String?,
);

Map<String, dynamic> _$QuestionToJson(_Question instance) => <String, dynamic>{
  'question_id': instance.questionId,
  'question_text': instance.questionText,
  'image': instance.image,
  'question_type': instance.questionType,
  'difficulty': instance.difficulty,
  'option_a': instance.optionA,
  'option_b': instance.optionB,
  'option_c': instance.optionC,
  'option_d': instance.optionD,
};
