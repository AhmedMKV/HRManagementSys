import 'package:json_annotation/json_annotation.dart';

part 'payroll_models.g.dart';

@JsonSerializable()
class SalaryInfo {
  final int id;
  final double baseSalary;
  final String effectiveDate;
  final EmployeeInfo employee;

  SalaryInfo({
    required this.id,
    required this.baseSalary,
    required this.effectiveDate,
    required this.employee,
  });

  factory SalaryInfo.fromJson(Map<String, dynamic> json) =>
      _$SalaryInfoFromJson(json);

  Map<String, dynamic> toJson() => _$SalaryInfoToJson(this);
}

@JsonSerializable()
class EmployeeInfo {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String? username;

  EmployeeInfo({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.username,
  });

  factory EmployeeInfo.fromJson(Map<String, dynamic> json) =>
      _$EmployeeInfoFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeInfoToJson(this);
}

@JsonSerializable()
class SetSalaryRequest {
  final int employeeId;
  final double baseSalary;
  final String effectiveDate;

  SetSalaryRequest({
    required this.employeeId,
    required this.baseSalary,
    required this.effectiveDate,
  });

  factory SetSalaryRequest.fromJson(Map<String, dynamic> json) =>
      _$SetSalaryRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SetSalaryRequestToJson(this);
}

@JsonSerializable()
class MySalaryInfo {
  final double baseSalary;
  final String effectiveDate;

  MySalaryInfo({
    required this.baseSalary,
    required this.effectiveDate,
  });

  factory MySalaryInfo.fromJson(Map<String, dynamic> json) =>
      _$MySalaryInfoFromJson(json);

  Map<String, dynamic> toJson() => _$MySalaryInfoToJson(this);
}
