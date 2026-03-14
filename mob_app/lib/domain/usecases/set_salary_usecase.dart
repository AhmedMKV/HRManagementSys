import '../repositories/payroll_repository.dart';

class SetSalaryUseCase {
  final PayrollRepository _repository;

  SetSalaryUseCase(this._repository);

  Future<void> execute(int employeeId, double baseSalary, DateTime effectiveDate) async {
    if (employeeId <= 0) {
      throw ArgumentError('Invalid employee ID');
    }
    if (baseSalary <= 0) {
      throw ArgumentError('Salary must be greater than 0');
    }
    if (effectiveDate.isAfter(DateTime.now())) {
      throw ArgumentError('Effective date cannot be in the future');
    }

    return await _repository.setSalary(employeeId, baseSalary, effectiveDate);
  }
}
