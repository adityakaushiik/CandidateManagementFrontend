enum UserRoles {
  admin(1),
  subAdmin(2),
  candidate(3);

  final int id;
  const UserRoles(this.id);

  static UserRoles? fromId(int? id) {
    switch (id) {
      case 1:
        return UserRoles.admin;
      case 2:
        return UserRoles.subAdmin;
      case 3:
        return UserRoles.candidate;
      default:
        return null;
    }
  }
}
