import '../../domain/entities/hr_employee.dart';
import '../../domain/repositories/hr_employee_repository.dart';
import '../datasources/remote/employee_api_service.dart';
import '../datasources/local/storage_service.dart';
import '../models/hr_employee_models.dart';
import '../../../core/exceptions.dart';

class EmployeeRepositoryImpl implements EmployeeRepository {
  final EmployeeApiService _employeeApiService;
  final StorageService _storageService;

  EmployeeRepositoryImpl({
    required EmployeeApiService employeeApiService,
    required StorageService storageService,
  })  : _employeeApiService = employeeApiService,
        _storageService = storageService;

  @override
  Future<List<HREmployeeEntity>> getEmployees() async {
    try {
      final token = await _storageService.getToken();
      if (token != null) {
        _employeeApiService.setToken(token);
      }

      final employees = await _employeeApiService.getEmployees();

      return employees.map((employee) => HREmployeeEntity(
        id: employee.id,
        firstName: employee.firstName,
        lastName: employee.lastName,
        email: employee.email,
        phoneNumber: employee.phoneNumber,
        department: employee.department,
        jobTitle: employee.jobTitle,
        hireDate: _parseDate(employee.hireDate),
        isActive: employee.isActive,
        username: employee.username,
      )).toList();
    } on AppException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to get employees: ${e.toString()}');
    }
  }

  @override
  Future<HREmployeeEntity> createEmployee(CreateEmployeeParams params) async {
    try {
      final token = await _storageService.getToken();
      if (token != null) {
        _employeeApiService.setToken(token);
      }

      final request = CreateEmployeeRequest(
        userId: params.userId,
        firstName: params.firstName,
        lastName: params.lastName,
        email: params.email,
        phoneNumber: params.phoneNumber,
        department: params.department,
        jobTitle: params.jobTitle,
        hireDate: params.hireDate.toIso8601String().split('T')[0], 
      );

      final employee = await _employeeApiService.createEmployee(request);

      return HREmployeeEntity(
        id: employee.id,
        firstName: employee.firstName,
        lastName: employee.lastName,
        email: employee.email,
        phoneNumber: employee.phoneNumber,
        department: employee.department,
        jobTitle: employee.jobTitle,
        hireDate: _parseDate(employee.hireDate),
        isActive: employee.isActive,
        username: employee.username,
      );
    } on AppException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to create employee: ${e.toString()}');
    }
  }

  @override
  Future<HREmployeeEntity> updateEmployee(int employeeId, UpdateEmployeeParams params) async {
    try {
      final token = await _storageService.getToken();
      if (token != null) {
        _employeeApiService.setToken(token);
      }

      final request = UpdateEmployeeRequest(
        firstName: params.firstName,
        lastName: params.lastName,
        email: params.email,
        phoneNumber: params.phoneNumber,
        department: params.department,
        jobTitle: params.jobTitle,
        isActive: params.isActive,
      );

      final employee = await _employeeApiService.updateEmployee(employeeId, request);

      return HREmployeeEntity(
        id: employee.id,
        firstName: employee.firstName,
        lastName: employee.lastName,
        email: employee.email,
        phoneNumber: employee.phoneNumber,
        department: employee.department,
        jobTitle: employee.jobTitle,
        hireDate: _parseDate(employee.hireDate),
        isActive: employee.isActive,
        username: employee.username,
      );
    } on AppException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to update employee: ${e.toString()}');
    }
  }

  DateTime _parseDate(String dateString) {
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      try {
        final parts = dateString.split('/');
        if (parts.length == 3) {
          final month = int.parse(parts[0]);
          final day = int.parse(parts[1]);
          final year = int.parse(parts[2]);
          return DateTime(year, month, day);
        }
      } catch (_) {}
      
      return DateTime.now();
    }
  }
}
