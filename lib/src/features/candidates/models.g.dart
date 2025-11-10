// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Links _$LinksFromJson(Map<String, dynamic> json) =>
    Links(url: json['url'] as String, name: json['name'] as String?);

Map<String, dynamic> _$LinksToJson(Links instance) => <String, dynamic>{
  'url': instance.url,
  'name': instance.name,
};

Experience _$ExperienceFromJson(Map<String, dynamic> json) => Experience(
  companyId: json['company_id'] as String,
  role: json['role'] as String,
  startDate: DateTime.parse(json['start_date'] as String),
  endDate: json['end_date'] == null
      ? null
      : DateTime.parse(json['end_date'] as String),
  description: json['description'] as String?,
);

Map<String, dynamic> _$ExperienceToJson(Experience instance) =>
    <String, dynamic>{
      'company_id': instance.companyId,
      'role': instance.role,
      'start_date': instance.startDate.toIso8601String(),
      'end_date': instance.endDate?.toIso8601String(),
      'description': instance.description,
    };

CandidateResponse _$CandidateResponseFromJson(Map<String, dynamic> json) =>
    CandidateResponse(
      id: json['_id'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      userId: json['user_id'] as String?,
      experienceYears: (json['experience_years'] as num?)?.toDouble(),
      currentJobTitle: json['current_job_title'] as String?,
      preferredLocations: (json['preferred_locations'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      salaryExpectation: (json['salary_expectation'] as num?)?.toDouble(),
      notes: json['notes'] as String?,
      experiences: (json['experiences'] as List<dynamic>?)
          ?.map((e) => Experience.fromJson(e as Map<String, dynamic>))
          .toList(),
      skills: (json['skills'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList(),
      profilePhotoUrl: json['profile_photo_url'] as String?,
      resumeUrl: json['resume_url'] as String?,
      links: (json['links'] as List<dynamic>?)
          ?.map((e) => Links.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CandidateResponseToJson(CandidateResponse instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'user_id': instance.userId,
      'experience_years': instance.experienceYears,
      'current_job_title': instance.currentJobTitle,
      'preferred_locations': instance.preferredLocations,
      'salary_expectation': instance.salaryExpectation,
      'notes': instance.notes,
      'experiences': instance.experiences,
      'skills': instance.skills,
      'profile_photo_url': instance.profilePhotoUrl,
      'resume_url': instance.resumeUrl,
      'links': instance.links,
    };

UserResponse _$UserResponseFromJson(Map<String, dynamic> json) => UserResponse(
  id: json['_id'] as String,
  firstName: json['first_name'] as String,
  lastName: json['last_name'] as String,
  email: json['email'] as String,
  phoneNumber: json['phone_number'] as String?,
  roleId: (json['role_id'] as num).toInt(),
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$UserResponseToJson(UserResponse instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'phone_number': instance.phoneNumber,
      'role_id': instance.roleId,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

UserWithCandidateResponse _$UserWithCandidateResponseFromJson(
  Map<String, dynamic> json,
) => UserWithCandidateResponse(
  id: json['_id'] as String,
  firstName: json['first_name'] as String,
  lastName: json['last_name'] as String,
  email: json['email'] as String,
  phoneNumber: json['phone_number'] as String?,
  roleId: (json['role_id'] as num).toInt(),
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  candidateId: json['candidate_id'] as String?,
  candidate: json['candidate'] == null
      ? null
      : CandidateResponse.fromJson(json['candidate'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UserWithCandidateResponseToJson(
  UserWithCandidateResponse instance,
) => <String, dynamic>{
  '_id': instance.id,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'email': instance.email,
  'phone_number': instance.phoneNumber,
  'role_id': instance.roleId,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
  'candidate_id': instance.candidateId,
  'candidate': instance.candidate,
};

CandidateUpdate _$CandidateUpdateFromJson(Map<String, dynamic> json) =>
    CandidateUpdate(
      skills: (json['skills'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      degree: json['degree'] as String?,
      totalExperience: (json['total_experience'] as num?)?.toDouble(),
      links: (json['links'] as List<dynamic>?)
          ?.map((e) => Links.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CandidateUpdateToJson(CandidateUpdate instance) =>
    <String, dynamic>{
      'skills': instance.skills,
      'degree': instance.degree,
      'total_experience': instance.totalExperience,
      'links': instance.links,
    };

UserWithCandidateCreate _$UserWithCandidateCreateFromJson(
  Map<String, dynamic> json,
) => UserWithCandidateCreate(
  experienceYears: (json['experience_years'] as num?)?.toDouble(),
  currentJobTitle: json['current_job_title'] as String?,
  preferredLocations: (json['preferred_locations'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  salaryExpectation: (json['salary_expectation'] as num?)?.toDouble(),
  notes: json['notes'] as String?,
  experiences: (json['experiences'] as List<dynamic>?)
      ?.map((e) => Experience.fromJson(e as Map<String, dynamic>))
      .toList(),
  skills: (json['skills'] as List<dynamic>?)?.map((e) => e as String).toList(),
  profilePhotoUrl: json['profile_photo_url'] as String?,
  resumeUrl: json['resume_url'] as String?,
  links: (json['links'] as List<dynamic>?)
      ?.map((e) => Links.fromJson(e as Map<String, dynamic>))
      .toList(),
  firstName: json['first_name'] as String,
  lastName: json['last_name'] as String,
  email: json['email'] as String,
  phoneNumber: json['phone_number'] as String?,
  roleId: (json['role_id'] as num).toInt(),
  location: json['location'] as String?,
  dateOfBirth: json['date_of_birth'] == null
      ? null
      : DateTime.parse(json['date_of_birth'] as String),
);

Map<String, dynamic> _$UserWithCandidateCreateToJson(
  UserWithCandidateCreate instance,
) => <String, dynamic>{
  'experience_years': instance.experienceYears,
  'current_job_title': instance.currentJobTitle,
  'preferred_locations': instance.preferredLocations,
  'salary_expectation': instance.salaryExpectation,
  'notes': instance.notes,
  'experiences': instance.experiences,
  'skills': instance.skills,
  'profile_photo_url': instance.profilePhotoUrl,
  'resume_url': instance.resumeUrl,
  'links': instance.links,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'email': instance.email,
  'phone_number': instance.phoneNumber,
  'role_id': instance.roleId,
  'location': instance.location,
  'date_of_birth': instance.dateOfBirth?.toIso8601String(),
};
