class HREmployeeEntity {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String? phoneNumber;
  final String? department;
  final String? jobTitle;
  final DateTime hireDate;
  final bool isActive;
  final String? username;

  HREmployeeEntity({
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

  String get fullName => '$firstName $lastName';

  HREmployeeEntity copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? department,
    String? jobTitle,
    DateTime? hireDate,
    bool? isActive,
    String? username,
  }) {
    return HREmployeeEntity(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      department: department ?? this.department,
      jobTitle: jobTitle ?? this.jobTitle,
      hireDate: hireDate ?? this.hireDate,
      isActive: isActive ?? this.isActive,
      username: username ?? this.username,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HREmployeeEntity && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'HREmployeeEntity(id: $id, firstName: $firstName, lastName: $lastName, email: $email, department: $department, jobTitle: $jobTitle, isActive: $isActive, username: $username)';
  }
}

class CreateEmployeeParams {
  final int userId;
  final String firstName;
  final String lastName;
  final String email;
  final String? phoneNumber;
  final String? department;
  final String? jobTitle;
  final DateTime hireDate;

  CreateEmployeeParams({
    required this.userId,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    this.department,
    this.jobTitle,
    required this.hireDate,
  });
}

class UpdateEmployeeParams {
  final String firstName;
  final String lastName;
  final String email;
  final String? phoneNumber;
  final String? department;
  final String? jobTitle;
  final bool isActive;

  UpdateEmployeeParams({
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    this.department,
    this.jobTitle,
    required this.isActive,
  });
}
