import 'package:json_annotation/json_annotation.dart';

part 'models.g.dart';

@JsonSerializable()
class SkillResponse {
  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String? category;
  final String? description;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  SkillResponse({
    required this.id,
    required this.name,
    this.category,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SkillResponse.fromJson(Map<String, dynamic> json) =>
      _$SkillResponseFromJson(json);
  Map<String, dynamic> toJson() => _$SkillResponseToJson(this);
}

@JsonSerializable()
class SkillListResponse {
  final int total;
  final int page;
  @JsonKey(name: 'page_size')
  final int pageSize;
  final List<SkillResponse> skills;

  SkillListResponse({
    required this.total,
    required this.page,
    required this.pageSize,
    required this.skills,
  });

  factory SkillListResponse.fromJson(Map<String, dynamic> json) =>
      _$SkillListResponseFromJson(json);
  Map<String, dynamic> toJson() => _$SkillListResponseToJson(this);
}

@JsonSerializable()
class SkillCreate {
  final String name;
  final String? category;
  final String? description;

  SkillCreate({required this.name, this.category, this.description});

  factory SkillCreate.fromJson(Map<String, dynamic> json) =>
      _$SkillCreateFromJson(json);
  Map<String, dynamic> toJson() => _$SkillCreateToJson(this);
}
