// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SkillResponse _$SkillResponseFromJson(Map<String, dynamic> json) =>
    SkillResponse(
      id: json['_id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$SkillResponseToJson(SkillResponse instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'name': instance.name,
      'description': instance.description,
    };

SkillListResponse _$SkillListResponseFromJson(Map<String, dynamic> json) =>
    SkillListResponse(
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      pageSize: (json['page_size'] as num).toInt(),
      skills: (json['skills'] as List<dynamic>)
          .map((e) => SkillResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SkillListResponseToJson(SkillListResponse instance) =>
    <String, dynamic>{
      'total': instance.total,
      'page': instance.page,
      'page_size': instance.pageSize,
      'skills': instance.skills,
    };

SkillCreate _$SkillCreateFromJson(Map<String, dynamic> json) => SkillCreate(
  name: json['name'] as String,
  description: json['description'] as String?,
);

Map<String, dynamic> _$SkillCreateToJson(SkillCreate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
    };

SkillUpdate _$SkillUpdateFromJson(Map<String, dynamic> json) => SkillUpdate(
  name: json['name'] as String?,
  description: json['description'] as String?,
);

Map<String, dynamic> _$SkillUpdateToJson(SkillUpdate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
    };
