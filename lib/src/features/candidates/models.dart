import 'package:json_annotation/json_annotation.dart';

part 'models.g.dart';

@JsonSerializable()
class Links {
  final String url;
  final String? name;

  Links({required this.url, this.name});

  factory Links.fromJson(Map<String, dynamic> json) => _$LinksFromJson(json);
  Map<String, dynamic> toJson() => _$LinksToJson(this);
}

@JsonSerializable()
class Experience {
  @JsonKey(name: 'company_id')
  final String companyId;
  final String role;
  @JsonKey(name: 'start_date')
  final DateTime startDate;
  @JsonKey(name: 'end_date')
  final DateTime? endDate;
  final String? description;

  Experience({
    required this.companyId,
    required this.role,
    required this.startDate,
    this.endDate,
    this.description,
  });

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);
  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}

@JsonSerializable()
class CandidateResponse {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;
  @JsonKey(name: 'user_id')
  final String? userId;
  @JsonKey(name: 'experience_years')
  final double? experienceYears;
  @JsonKey(name: 'current_job_title')
  final String? currentJobTitle;
  @JsonKey(name: 'preferred_locations')
  final List<String>? preferredLocations;
  @JsonKey(name: 'salary_expectation')
  final double? salaryExpectation;
  final String? notes;
  final List<Experience>? experiences;
  final List<Map<String, dynamic>>? skills;
  @JsonKey(name: 'profile_photo_url')
  final String? profilePhotoUrl;
  @JsonKey(name: 'resume_url')
  final String? resumeUrl;
  final List<Links>? links;

  CandidateResponse({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.userId,
    this.experienceYears,
    this.currentJobTitle,
    this.preferredLocations,
    this.salaryExpectation,
    this.notes,
    this.experiences,
    this.skills,
    this.profilePhotoUrl,
    this.resumeUrl,
    this.links,
  });

  factory CandidateResponse.fromJson(Map<String, dynamic> json) =>
      _$CandidateResponseFromJson(json);
  Map<String, dynamic> toJson() => _$CandidateResponseToJson(this);
}

@JsonSerializable()
class UserResponse {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'first_name')
  final String firstName;
  @JsonKey(name: 'last_name')
  final String lastName;
  final String email;
  @JsonKey(name: 'phone_number')
  final String? phoneNumber;
  @JsonKey(name: 'role_id')
  final int roleId;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  UserResponse({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    required this.roleId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) =>
      _$UserResponseFromJson(json);
  Map<String, dynamic> toJson() => _$UserResponseToJson(this);
}

@JsonSerializable()
class UserWithCandidateResponse {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'first_name')
  final String firstName;
  @JsonKey(name: 'last_name')
  final String lastName;
  final String email;
  @JsonKey(name: 'phone_number')
  final String? phoneNumber;
  @JsonKey(name: 'role_id')
  final int roleId;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;
  @JsonKey(name: 'candidate_id')
  final String? candidateId;
  final CandidateResponse? candidate;

  UserWithCandidateResponse({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    required this.roleId,
    required this.createdAt,
    required this.updatedAt,
    this.candidateId,
    this.candidate,
  });

  factory UserWithCandidateResponse.fromJson(Map<String, dynamic> json) =>
      _$UserWithCandidateResponseFromJson(json);
  Map<String, dynamic> toJson() => _$UserWithCandidateResponseToJson(this);
}

@JsonSerializable()
class CandidateUpdate {
  final List<String>? skills;
  final String? degree;
  @JsonKey(name: 'total_experience')
  final double? totalExperience;
  final List<Links>? links;

  CandidateUpdate({this.skills, this.degree, this.totalExperience, this.links});

  factory CandidateUpdate.fromJson(Map<String, dynamic> json) =>
      _$CandidateUpdateFromJson(json);
  Map<String, dynamic> toJson() => _$CandidateUpdateToJson(this);
}

@JsonSerializable()
class UserWithCandidateCreate {
  @JsonKey(name: 'experience_years')
  final double? experienceYears;
  @JsonKey(name: 'current_job_title')
  final String? currentJobTitle;
  @JsonKey(name: 'preferred_locations')
  final List<String>? preferredLocations;
  @JsonKey(name: 'salary_expectation')
  final double? salaryExpectation;
  final String? notes;
  final List<Experience>? experiences;
  final List<String>? skills;
  @JsonKey(name: 'profile_photo_url')
  final String? profilePhotoUrl;
  @JsonKey(name: 'resume_url')
  final String? resumeUrl;
  final List<Links>? links;
  @JsonKey(name: 'first_name')
  final String firstName;
  @JsonKey(name: 'last_name')
  final String lastName;
  final String email;
  @JsonKey(name: 'phone_number')
  final String? phoneNumber;
  @JsonKey(name: 'role_id')
  final int roleId;
  final String? location;
  @JsonKey(name: 'date_of_birth')
  final DateTime? dateOfBirth;

  UserWithCandidateCreate({
    this.experienceYears,
    this.currentJobTitle,
    this.preferredLocations,
    this.salaryExpectation,
    this.notes,
    this.experiences,
    this.skills,
    this.profilePhotoUrl,
    this.resumeUrl,
    this.links,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    required this.roleId,
    this.location,
    this.dateOfBirth,
  });

  factory UserWithCandidateCreate.fromJson(Map<String, dynamic> json) =>
      _$UserWithCandidateCreateFromJson(json);
  Map<String, dynamic> toJson() => _$UserWithCandidateCreateToJson(this);
}
