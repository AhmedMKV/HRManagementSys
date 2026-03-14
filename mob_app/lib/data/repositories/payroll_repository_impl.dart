import '../../domain/entities/salary.dart';
import '../../domain/repositories/payroll_repository.dart';
import '../datasources/remote/payroll_api_service.dart';
import '../datasources/local/storage_service.dart';
import '../models/payroll_models.dart';
import '../../../core/exceptions.dart';

class PayrollRepositoryImpl implements PayrollRepository {
  final PayrollApiService _payrollApiService;
  final StorageService _storageService;

  PayrollRepositoryImpl({
    required PayrollApiService payrollApiService,
    required StorageService storageService,
  })  : _payrollApiService = payrollApiService,
        _storageService = storageService;

  @override
  Future<List<Salary>> getSalaries() async {
    try {
      final token = await _storageService.getToken();
      if (token != null) {
        _payrollApiService.setToken(token);
      }

      final salaryInfos = await _payrollApiService.getSalaries();
      
      return salaryInfos.map((salaryInfo) => Salary(
        id: salaryInfo.id,
        baseSalary: salaryInfo.baseSalary,
        effectiveDate: DateTime.parse(salaryInfo.effectiveDate),
        employee: Employee(
          id: salaryInfo.employee.id,
          firstName: salaryInfo.employee.firstName,
          lastName: salaryInfo.employee.lastName,
          email: salaryInfo.employee.email,
          username: salaryInfo.employee.username,
        ),
      )).toList();
    } on AppException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to get salaries: ${e.toString()}');
    }
  }

  @override
  Future<void> setSalary(int employeeId, double baseSalary, DateTime effectiveDate) async {
    try {
      final token = await _storageService.getToken();
      if (token != null) {
        _payrollApiService.setToken(token);
      }

      final request = SetSalaryRequest(
        employeeId: employeeId,
        baseSalary: baseSalary,
        effectiveDate: effectiveDate.toIso8601String().split('T')[0], // Format as YYYY-MM-DD
      );

      await _payrollApiService.setSalary(request);
    } on AppException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to set salary: ${e.toString()}');
    }
  }

  @override
  Future<double?> getMySalary() async {
    try {
      final token = await _storageService.getToken();
      if (token != null) {
        _payrollApiService.setToken(token);
      }

      final mySalaryInfo = await _payrollApiService.getMySalary();
      return mySalaryInfo.baseSalary;
    } on AppException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to get my salary: ${e.toString()}');
    }
  }
}
