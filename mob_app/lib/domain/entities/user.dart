class User {
  final int id;
  final String username;
  final String email;
  final String token;
  final String? firstName;
  final String? lastName;
  final String? phoneNumber;
  final String? department;
  final String? jobTitle;
  final List<String> permissions;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.token,
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.department,
    this.jobTitle,
    this.permissions = const [],
  });

  User copyWith({
    int? id,
    String? username,
    String? email,
    String? token,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? department,
    String? jobTitle,
    List<String>? permissions,
  }) {
    return User(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      token: token ?? this.token,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      department: department ?? this.department,
      jobTitle: jobTitle ?? this.jobTitle,
      permissions: permissions ?? this.permissions,
    );
  }

  String get fullName {
    if (firstName != null && lastName != null) {
      return '$firstName $lastName';
    }
    return username;
  }

  bool hasPermission(String permission) {
    return permissions.contains(permission);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'User(id: $id, username: $username, email: $email, permissions: $permissions)';
  }
}
