import 'package:json_annotation/json_annotation.dart';

part 'models.g.dart';

@JsonSerializable()
class LinksModel {
  final String? linkedin;
  final String? github;
  final String? portfolio;
  final List<String>? other;

  LinksModel({this.linkedin, this.github, this.portfolio, this.other});

  factory LinksModel.fromJson(Map<String, dynamic> json) =>
      _$LinksModelFromJson(json);
  Map<String, dynamic> toJson() => _$LinksModelToJson(this);
}

@JsonSerializable()
class CandidateResponse {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'first_name')
  final String firstName;
  @JsonKey(name: 'last_name')
  final String lastName;
  @JsonKey(name: 'date_of_birth')
  final DateTime? dateOfBirth;
  @JsonKey(name: 'phone_number')
  final String phoneNumber;
  final String? location;
  final String email;
  final List<String>? skills;
  final String? degree;
  @JsonKey(name: 'total_experience')
  final double? totalExperience;
  final LinksModel? links;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  CandidateResponse({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.dateOfBirth,
    required this.phoneNumber,
    this.location,
    required this.email,
    this.skills,
    this.degree,
    this.totalExperience,
    this.links,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CandidateResponse.fromJson(Map<String, dynamic> json) =>
      _$CandidateResponseFromJson(json);
  Map<String, dynamic> toJson() => _$CandidateResponseToJson(this);
}

@JsonSerializable()
class CandidateListResponse {
  final int total;
  final int page;
  @JsonKey(name: 'page_size')
  final int pageSize;
  final List<CandidateResponse> candidates;

  CandidateListResponse({
    required this.total,
    required this.page,
    required this.pageSize,
    required this.candidates,
  });

  factory CandidateListResponse.fromJson(Map<String, dynamic> json) =>
      _$CandidateListResponseFromJson(json);
  Map<String, dynamic> toJson() => _$CandidateListResponseToJson(this);
}

@JsonSerializable()
class CandidateCreate {
  @JsonKey(name: 'first_name')
  final String firstName;
  @JsonKey(name: 'last_name')
  final String lastName;
  @JsonKey(name: 'date_of_birth')
  final DateTime? dateOfBirth;
  @JsonKey(name: 'phone_number')
  final String phoneNumber;
  final String? location;
  final String email;
  final List<String>? skills;
  final String? degree;
  @JsonKey(name: 'total_experience')
  final double? totalExperience;
  final LinksModel? links;

  CandidateCreate({
    required this.firstName,
    required this.lastName,
    this.dateOfBirth,
    required this.phoneNumber,
    this.location,
    required this.email,
    this.skills,
    this.degree,
    this.totalExperience,
    this.links,
  });

  factory CandidateCreate.fromJson(Map<String, dynamic> json) =>
      _$CandidateCreateFromJson(json);
  Map<String, dynamic> toJson() => _$CandidateCreateToJson(this);
}
