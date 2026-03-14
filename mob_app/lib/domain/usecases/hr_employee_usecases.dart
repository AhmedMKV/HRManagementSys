import '../entities/hr_employee.dart';
import '../repositories/hr_employee_repository.dart';

class GetEmployeesUseCase {
  final EmployeeRepository _repository;

  GetEmployeesUseCase(this._repository);

  Future<List<HREmployeeEntity>> execute() async {
    return await _repository.getEmployees();
  }
}

class CreateEmployeeUseCase {
  final EmployeeRepository _repository;

  CreateEmployeeUseCase(this._repository);

  Future<HREmployeeEntity> execute(CreateEmployeeParams params) async {
    if (params.userId <= 0) {
      throw ArgumentError('Invalid user ID');
    }
    if (params.firstName.trim().isEmpty || params.lastName.trim().isEmpty) {
      throw ArgumentError('First name and last name are required');
    }
    if (params.email.trim().isEmpty || !params.email.contains('@')) {
      throw ArgumentError('Valid email is required');
    }
    if (params.hireDate.isAfter(DateTime.now())) {
      throw ArgumentError('Hire date cannot be in the future');
    }

    return await _repository.createEmployee(params);
  }
}

class UpdateEmployeeUseCase {
  final EmployeeRepository _repository;

  UpdateEmployeeUseCase(this._repository);

  Future<HREmployeeEntity> execute(int employeeId, UpdateEmployeeParams params) async {
    if (employeeId <= 0) {
      throw ArgumentError('Invalid employee ID');
    }
    if (params.firstName.trim().isEmpty || params.lastName.trim().isEmpty) {
      throw ArgumentError('First name and last name are required');
    }
    if (params.email.trim().isEmpty || !params.email.contains('@')) {
      throw ArgumentError('Valid email is required');
    }

    return await _repository.updateEmployee(employeeId, params);
  }
}
