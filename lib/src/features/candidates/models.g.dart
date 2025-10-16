// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LinksModel _$LinksModelFromJson(Map<String, dynamic> json) => LinksModel(
  linkedin: json['linkedin'] as String?,
  github: json['github'] as String?,
  portfolio: json['portfolio'] as String?,
  other: (json['other'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$LinksModelToJson(LinksModel instance) =>
    <String, dynamic>{
      'linkedin': instance.linkedin,
      'github': instance.github,
      'portfolio': instance.portfolio,
      'other': instance.other,
    };

CandidateResponse _$CandidateResponseFromJson(Map<String, dynamic> json) =>
    CandidateResponse(
      id: json['_id'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      dateOfBirth: json['date_of_birth'] == null
          ? null
          : DateTime.parse(json['date_of_birth'] as String),
      phoneNumber: json['phone_number'] as String,
      location: json['location'] as String?,
      email: json['email'] as String,
      skills: (json['skills'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      degree: json['degree'] as String?,
      totalExperience: (json['total_experience'] as num?)?.toDouble(),
      links: json['links'] == null
          ? null
          : LinksModel.fromJson(json['links'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$CandidateResponseToJson(CandidateResponse instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'date_of_birth': instance.dateOfBirth?.toIso8601String(),
      'phone_number': instance.phoneNumber,
      'location': instance.location,
      'email': instance.email,
      'skills': instance.skills,
      'degree': instance.degree,
      'total_experience': instance.totalExperience,
      'links': instance.links,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

CandidateListResponse _$CandidateListResponseFromJson(
  Map<String, dynamic> json,
) => CandidateListResponse(
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  pageSize: (json['page_size'] as num).toInt(),
  candidates: (json['candidates'] as List<dynamic>)
      .map((e) => CandidateResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CandidateListResponseToJson(
  CandidateListResponse instance,
) => <String, dynamic>{
  'total': instance.total,
  'page': instance.page,
  'page_size': instance.pageSize,
  'candidates': instance.candidates,
};

CandidateCreate _$CandidateCreateFromJson(Map<String, dynamic> json) =>
    CandidateCreate(
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      dateOfBirth: json['date_of_birth'] == null
          ? null
          : DateTime.parse(json['date_of_birth'] as String),
      phoneNumber: json['phone_number'] as String,
      location: json['location'] as String?,
      email: json['email'] as String,
      skills: (json['skills'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      degree: json['degree'] as String?,
      totalExperience: (json['total_experience'] as num?)?.toDouble(),
      links: json['links'] == null
          ? null
          : LinksModel.fromJson(json['links'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CandidateCreateToJson(CandidateCreate instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'date_of_birth': instance.dateOfBirth?.toIso8601String(),
      'phone_number': instance.phoneNumber,
      'location': instance.location,
      'email': instance.email,
      'skills': instance.skills,
      'degree': instance.degree,
      'total_experience': instance.totalExperience,
      'links': instance.links,
    };
