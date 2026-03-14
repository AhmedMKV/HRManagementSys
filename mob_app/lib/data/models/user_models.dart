import 'package:json_annotation/json_annotation.dart';

part 'user_models.g.dart';

@JsonSerializable()
class HRUser {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final bool isActive;
  final List<HRRole>? roles;

  HRUser({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.isActive,
    this.roles,
  });

  factory HRUser.fromJson(Map<String, dynamic> json) => HRUser(
    id: json['id'] ?? 0,
    username: json['username'] ?? '',
    email: json['email'] ?? '',
    firstName: json['firstName'] ?? '',
    lastName: json['lastName'] ?? '',
    isActive: json['isActive'] ?? true,
    roles: json['roles'] != null
        ? (json['roles'] as List<dynamic>?)
            ?.map((role) => HRRole.fromJson(role as Map<String, dynamic>))
            .toList()
        : [],
  );

  Map<String, dynamic> toJson() => _$HRUserToJson(this);

  String get fullName => '$firstName $lastName';
  String get roleNames => roles?.map((role) => role.name).join(', ') ?? 'No roles';
}

@JsonSerializable()
class HRRole {
  final int id;
  final String name;
  final String description;
  final List<HRPermission>? permissions;

  HRRole({
    required this.id,
    required this.name,
    required this.description,
    this.permissions,
  });

  factory HRRole.fromJson(Map<String, dynamic> json) => HRRole(
    id: json['id'] ?? 0,
    name: json['name'] ?? '',
    description: json['description'] ?? '',
    permissions: json['permissions'] != null
        ? (json['permissions'] as List<dynamic>?)
            ?.map((permission) => HRPermission.fromJson(permission as Map<String, dynamic>))
            .toList()
        : null,
  );

  Map<String, dynamic> toJson() => _$HRRoleToJson(this);
}

@JsonSerializable()
class HRPermission {
  final int id;
  final String name;
  final String description;

  HRPermission({
    required this.id,
    required this.name,
    required this.description,
  });

  factory HRPermission.fromJson(Map<String, dynamic> json) => HRPermission(
    id: json['id'] ?? 0,
    name: json['name'] ?? '',
    description: json['description'] ?? '',
  );

  Map<String, dynamic> toJson() => _$HRPermissionToJson(this);
}

@JsonSerializable()
class CreateUserRequest {
  final String username;
  final String email;
  final String passwordHash;
  final String firstName;
  final String lastName;
  final List<int>? roleIds;

  CreateUserRequest({
    required this.username,
    required this.email,
    required this.passwordHash,
    required this.firstName,
    required this.lastName,
    this.roleIds,
  });

  factory CreateUserRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateUserRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateUserRequestToJson(this);
}

@JsonSerializable()
class UpdateUserRequest {
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final bool? isActive;
  final List<int>? roleIds;

  UpdateUserRequest({
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.isActive,
    this.roleIds,
  });

  factory UpdateUserRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateUserRequestToJson(this);
}
