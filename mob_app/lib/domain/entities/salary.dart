class Salary {
  final int id;
  final double baseSalary;
  final DateTime effectiveDate;
  final Employee employee;

  Salary({
    required this.id,
    required this.baseSalary,
    required this.effectiveDate,
    required this.employee,
  });

  Salary copyWith({
    int? id,
    double? baseSalary,
    DateTime? effectiveDate,
    Employee? employee,
  }) {
    return Salary(
      id: id ?? this.id,
      baseSalary: baseSalary ?? this.baseSalary,
      effectiveDate: effectiveDate ?? this.effectiveDate,
      employee: employee ?? this.employee,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Salary && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Salary(id: $id, baseSalary: $baseSalary, effectiveDate: $effectiveDate, employee: $employee)';
  }
}

class Employee {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String? username;

  Employee({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.username,
  });

  String get fullName => '$firstName $lastName';
  String get displayName => username ?? fullName;

  Employee copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? email,
    String? username,
  }) {
    return Employee(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      username: username ?? this.username,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Employee && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Employee(id: $id, firstName: $firstName, lastName: $lastName, email: $email, username: $username)';
  }
}
