import 'package:json_annotation/json_annotation.dart';

part 'hr_employee_models.g.dart';

@JsonSerializable()
class HREmployee {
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

  HREmployee({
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
  });

  factory HREmployee.fromJson(Map<String, dynamic> json) => HREmployee(
    id: json['id'] ?? 0,
    firstName: json['firstName'] ?? '',
    lastName: json['lastName'] ?? '',
    email: json['email'] ?? '',
    phoneNumber: json['phoneNumber'],
    department: json['department'],
    jobTitle: json['jobTitle'],
    hireDate: json['hireDate'] ?? '',
    isActive: json['isActive'] ?? true,
    username: json['username'],
  );

  Map<String, dynamic> toJson() => _$HREmployeeToJson(this);

  String get fullName => '$firstName $lastName';
}

@JsonSerializable()
class CreateEmployeeRequest {
  final int userId;
  final String firstName;
  final String lastName;
  final String email;
  final String? phoneNumber;
  final String? department;
  final String? jobTitle;
  final String hireDate;

  CreateEmployeeRequest({
    required this.userId,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    this.department,
    this.jobTitle,
    required this.hireDate,
  });

  factory CreateEmployeeRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateEmployeeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateEmployeeRequestToJson(this);
}

@JsonSerializable()
class UpdateEmployeeRequest {
  final String firstName;
  final String lastName;
  final String email;
  final String? phoneNumber;
  final String? department;
  final String? jobTitle;
  final bool isActive;

  UpdateEmployeeRequest({
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    this.department,
    this.jobTitle,
    required this.isActive,
  });

  factory UpdateEmployeeRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateEmployeeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateEmployeeRequestToJson(this);
}
