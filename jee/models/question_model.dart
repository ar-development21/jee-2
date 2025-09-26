import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_model.freezed.dart';
part 'question_model.g.dart';

@freezed
abstract class Question with _$Question {
  const factory Question({
    @JsonKey(name: 'question_id') required int questionId,
    @JsonKey(name: 'question_text') required String questionText,
    String? image,
    @JsonKey(name: 'question_type') required String questionType,
    required String difficulty,
    @JsonKey(name: 'option_a') String? optionA,
    @JsonKey(name: 'option_b') String? optionB,
    @JsonKey(name: 'option_c') String? optionC,
    @JsonKey(name: 'option_d') String? optionD,
  }) = _Question;

  factory Question.fromJson(Map<String, dynamic> json) =>
      _$QuestionFromJson(json);
}
