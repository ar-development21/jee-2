import 'package:freezed_annotation/freezed_annotation.dart';

part 'subject_model.freezed.dart';
part 'subject_model.g.dart';

@freezed
abstract class Subject with _$Subject {
  const factory Subject({
    @JsonKey(name: 'subject_name') required String name,
    required List<Unit> units,
  }) = _Subject;

  factory Subject.fromJson(Map<String, dynamic> json) =>
      _$SubjectFromJson(json);
}

@freezed
abstract class Unit with _$Unit {
  const factory Unit({
    @JsonKey(name: 'unit_name') required String name,
    required List<Chapter> chapters,
  }) = _Unit;

  factory Unit.fromJson(Map<String, dynamic> json) => _$UnitFromJson(json);
}

@freezed
abstract class Chapter with _$Chapter {
  const factory Chapter({
    @JsonKey(name: 'chapter_id') required int id,
    @JsonKey(name: 'chapter_name') required String name,
    String? label,
  }) = _Chapter;

  factory Chapter.fromJson(Map<String, dynamic> json) =>
      _$ChapterFromJson(json);
}
