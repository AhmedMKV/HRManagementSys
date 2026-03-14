class HRUserEntity {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final bool isActive;
  final List<HRRoleEntity> roles;

  HRUserEntity({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.isActive,
    required this.roles,
  });

  String get fullName => '$firstName $lastName';
  String get roleNames => roles.map((role) => role.name).join(', ');

  HRUserEntity copyWith({
    int? id,
    String? username,
    String? email,
    String? firstName,
    String? lastName,
    bool? isActive,
    List<HRRoleEntity>? roles,
  }) {
    return HRUserEntity(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      isActive: isActive ?? this.isActive,
      roles: roles ?? this.roles,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HRUserEntity && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'HRUserEntity(id: $id, username: $username, email: $email, firstName: $firstName, lastName: $lastName, isActive: $isActive, roles: $roles)';
  }
}

class HRRoleEntity {
  final int id;
  final String name;
  final String description;
  final List<HRPermissionEntity>? permissions;

  HRRoleEntity({
    required this.id,
    required this.name,
    required this.description,
    this.permissions,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HRRoleEntity && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'HRRoleEntity(id: $id, name: $name, description: $description, permissions: $permissions)';
  }
}

class HRPermissionEntity {
  final int id;
  final String name;
  final String description;

  HRPermissionEntity({
    required this.id,
    required this.name,
    required this.description,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HRPermissionEntity && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'HRPermissionEntity(id: $id, name: $name, description: $description)';
  }
}

class CreateUserParams {
  final String username;
  final String email;
  final String password;
  final String firstName;
  final String lastName;
  final List<int>? roleIds;

  CreateUserParams({
    required this.username,
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
    this.roleIds,
  });
}

class UpdateUserParams {
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final bool? isActive;
  final List<int>? roleIds;

  UpdateUserParams({
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.isActive,
    this.roleIds,
  });
}
