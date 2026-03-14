// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hr_employee_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HREmployee _$HREmployeeFromJson(Map<String, dynamic> json) => HREmployee(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  email: json['email'] as String,
  phoneNumber: json['phoneNumber'] as String?,
  department: json['department'] as String?,
  jobTitle: json['jobTitle'] as String?,
  hireDate: json['hireDate'] as String,
  isActive: json['isActive'] as bool,
  username: json['username'] as String?,
);

Map<String, dynamic> _$HREmployeeToJson(HREmployee instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'phoneNumber': instance.phoneNumber,
      'department': instance.department,
      'jobTitle': instance.jobTitle,
      'hireDate': instance.hireDate,
      'isActive': instance.isActive,
      'username': instance.username,
    };

CreateEmployeeRequest _$CreateEmployeeRequestFromJson(
  Map<String, dynamic> json,
) => CreateEmployeeRequest(
  userId: (json['userId'] as num).toInt(),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  email: json['email'] as String,
  phoneNumber: json['phoneNumber'] as String?,
  department: json['department'] as String?,
  jobTitle: json['jobTitle'] as String?,
  hireDate: json['hireDate'] as String,
);

Map<String, dynamic> _$CreateEmployeeRequestToJson(
  CreateEmployeeRequest instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'email': instance.email,
  'phoneNumber': instance.phoneNumber,
  'department': instance.department,
  'jobTitle': instance.jobTitle,
  'hireDate': instance.hireDate,
};

UpdateEmployeeRequest _$UpdateEmployeeRequestFromJson(
  Map<String, dynamic> json,
) => UpdateEmployeeRequest(
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  email: json['email'] as String,
  phoneNumber: json['phoneNumber'] as String?,
  department: json['department'] as String?,
  jobTitle: json['jobTitle'] as String?,
  isActive: json['isActive'] as bool,
);

Map<String, dynamic> _$UpdateEmployeeRequestToJson(
  UpdateEmployeeRequest instance,
) => <String, dynamic>{
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'email': instance.email,
  'phoneNumber': instance.phoneNumber,
  'department': instance.department,
  'jobTitle': instance.jobTitle,
  'isActive': instance.isActive,
};
