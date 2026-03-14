import 'package:json_annotation/json_annotation.dart';

part 'employee_models.g.dart';

@JsonSerializable()
class EmployeeInfo {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String? phoneNumber;
  final String? department;
  final String? jobTitle;
  final String hireDate;
  final bool isActive;
  final String? username;
  final dynamic salary; 
  final List<String> permissions;

  EmployeeInfo({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    this.department,
    this.jobTitle,
    required this.hireDate,
    required this.isActive,
    this.username,
    this.salary,
    required this.permissions,
  });

  factory EmployeeInfo.fromJson(Map<String, dynamic> json) =>
      _$EmployeeInfoFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeInfoToJson(this);
}

@JsonSerializable(genericArgumentFactories: true)
class ApiResponse<T> {
  final String message;
  final T? data;

  ApiResponse({
    required this.message,
    this.data,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$ApiResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object Function(T value) toJsonT) =>
      _$ApiResponseToJson(this, toJsonT);
}
