import '../entities/hr_employee.dart';

abstract class EmployeeRepository {
  Future<List<HREmployeeEntity>> getEmployees();
  Future<HREmployeeEntity> createEmployee(CreateEmployeeParams params);
  Future<HREmployeeEntity> updateEmployee(int employeeId, UpdateEmployeeParams params);
}
