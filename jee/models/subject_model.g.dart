// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Subject _$SubjectFromJson(Map<String, dynamic> json) => _Subject(
  name: json['subject_name'] as String,
  units:
      (json['units'] as List<dynamic>)
          .map((e) => Unit.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$SubjectToJson(_Subject instance) => <String, dynamic>{
  'subject_name': instance.name,
  'units': instance.units,
};

_Unit _$UnitFromJson(Map<String, dynamic> json) => _Unit(
  name: json['unit_name'] as String,
  chapters:
      (json['chapters'] as List<dynamic>)
          .map((e) => Chapter.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$UnitToJson(_Unit instance) => <String, dynamic>{
  'unit_name': instance.name,
  'chapters': instance.chapters,
};

_Chapter _$ChapterFromJson(Map<String, dynamic> json) => _Chapter(
  id: (json['chapter_id'] as num).toInt(),
  name: json['chapter_name'] as String,
  label: json['label'] as String?,
);

Map<String, dynamic> _$ChapterToJson(_Chapter instance) => <String, dynamic>{
  'chapter_id': instance.id,
  'chapter_name': instance.name,
  'label': instance.label,
};
