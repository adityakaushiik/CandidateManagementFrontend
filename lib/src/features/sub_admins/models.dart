class UserResponse {
  final String id;
  final String name;
  final String email;
  final String? phoneNumber;
  final int roleId;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserResponse({
    required this.id,
    required this.name,
    required this.email,
    required this.roleId,
    required this.createdAt,
    required this.updatedAt,
    this.phoneNumber,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    final first =
        (json['first_name'] as String?) ?? (json['firstName'] as String?);
    final last =
        (json['last_name'] as String?) ?? (json['lastName'] as String?);
    final combined = [
      if (first != null && first.trim().isNotEmpty) first.trim(),
      if (last != null && last.trim().isNotEmpty) last.trim(),
    ].join(' ').trim();
    final fallbackName = (json['name'] as String?)?.trim();

    return UserResponse(
      id: json['_id'] as String,
      name: combined.isNotEmpty ? combined : (fallbackName ?? ''),
      email: json['email'] as String,
      phoneNumber: json['phone_number'] as String?,
      roleId: (json['role_id'] as num).toInt(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }
}

class UserSearchResponse {
  final int total;
  final int page;
  final int pageSize;
  final List<UserResponse> results;

  UserSearchResponse({
    required this.total,
    required this.page,
    required this.pageSize,
    required this.results,
  });

  factory UserSearchResponse.fromJson(Map<String, dynamic> json) =>
      UserSearchResponse(
        total: json['total'] as int,
        page: json['page'] as int,
        pageSize: json['page_size'] as int,
        results: (json['results'] as List<dynamic>)
            .map((e) => UserResponse.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}
