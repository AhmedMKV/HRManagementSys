import '../entities/salary.dart';

abstract class PayrollRepository {
  Future<List<Salary>> getSalaries();
  Future<void> setSalary(int employeeId, double baseSalary, DateTime effectiveDate);
  Future<double?> getMySalary();
}
