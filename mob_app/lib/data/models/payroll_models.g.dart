// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalaryInfo _$SalaryInfoFromJson(Map<String, dynamic> json) => SalaryInfo(
  id: (json['id'] as num).toInt(),
  baseSalary: (json['baseSalary'] as num).toDouble(),
  effectiveDate: json['effectiveDate'] as String,
  employee: EmployeeInfo.fromJson(json['employee'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SalaryInfoToJson(SalaryInfo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'baseSalary': instance.baseSalary,
      'effectiveDate': instance.effectiveDate,
      'employee': instance.employee,
    };

EmployeeInfo _$EmployeeInfoFromJson(Map<String, dynamic> json) => EmployeeInfo(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  email: json['email'] as String,
  username: json['username'] as String?,
);

Map<String, dynamic> _$EmployeeInfoToJson(EmployeeInfo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'username': instance.username,
    };

SetSalaryRequest _$SetSalaryRequestFromJson(Map<String, dynamic> json) =>
    SetSalaryRequest(
      employeeId: (json['employeeId'] as num).toInt(),
      baseSalary: (json['baseSalary'] as num).toDouble(),
      effectiveDate: json['effectiveDate'] as String,
    );

Map<String, dynamic> _$SetSalaryRequestToJson(SetSalaryRequest instance) =>
    <String, dynamic>{
      'employeeId': instance.employeeId,
      'baseSalary': instance.baseSalary,
      'effectiveDate': instance.effectiveDate,
    };

MySalaryInfo _$MySalaryInfoFromJson(Map<String, dynamic> json) => MySalaryInfo(
  baseSalary: (json['baseSalary'] as num).toDouble(),
  effectiveDate: json['effectiveDate'] as String,
);

Map<String, dynamic> _$MySalaryInfoToJson(MySalaryInfo instance) =>
    <String, dynamic>{
      'baseSalary': instance.baseSalary,
      'effectiveDate': instance.effectiveDate,
    };
