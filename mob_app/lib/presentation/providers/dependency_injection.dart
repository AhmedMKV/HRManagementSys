import '../../data/datasources/local/storage_service.dart';
import '../../data/datasources/remote/api_service.dart';
import '../../data/datasources/remote/payroll_api_service.dart';
import '../../data/datasources/remote/employee_api_service.dart';
import '../../data/datasources/remote/user_api_service.dart';
import '../../data/datasources/remote/role_api_service.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/payroll_repository_impl.dart';
import '../../data/repositories/hr_employee_repository_impl.dart';
import '../../data/repositories/hr_user_repository_impl.dart';
import '../../data/repositories/role_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/payroll_repository.dart';
import '../../domain/repositories/hr_employee_repository.dart';
import '../../domain/repositories/hr_user_repository.dart';
import '../../domain/repositories/role_repository.dart';
import '../../domain/usecases/get_current_user_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/get_salaries_usecase.dart';
import '../../domain/usecases/set_salary_usecase.dart';
import '../../domain/usecases/get_my_salary_usecase.dart';
import '../../domain/usecases/hr_employee_usecases.dart';
import '../../domain/usecases/hr_user_usecases.dart';
import '../../domain/usecases/role_usecases.dart';
import 'auth_provider.dart';
import 'payroll_provider.dart';
import 'hr_provider.dart';
import 'role_provider.dart';

class DependencyInjection {
  static late AuthRepository _authRepository;
  static late PayrollRepository _payrollRepository;
  static late EmployeeRepository _employeeRepository;
  static late UserRepository _userRepository;
  static late RoleRepository _roleRepository;
  static late LoginUseCase _loginUseCase;
  static late LogoutUseCase _logoutUseCase;
  static late GetCurrentUserUseCase _getCurrentUserUseCase;
  static late GetSalariesUseCase _getSalariesUseCase;
  static late SetSalaryUseCase _setSalaryUseCase;
  static late GetMySalaryUseCase _getMySalaryUseCase;
  static late GetEmployeesUseCase _getEmployeesUseCase;
  static late CreateEmployeeUseCase _createEmployeeUseCase;
  static late UpdateEmployeeUseCase _updateEmployeeUseCase;
  static late GetUsersUseCase _getUsersUseCase;
  static late GetUserUseCase _getUserUseCase;
  static late CreateUserUseCase _createUserUseCase;
  static late UpdateUserUseCase _updateUserUseCase;
  static late DeleteUserUseCase _deleteUserUseCase;
  static late GetRolesUseCase _getRolesUseCase;
  static late GetPermissionsUseCase _getPermissionsUseCase;
  static late AddPermissionToRoleUseCase _addPermissionToRoleUseCase;
  static late RemovePermissionFromRoleUseCase _removePermissionFromRoleUseCase;
  static late AuthProvider _authProvider;
  static late PayrollProvider _payrollProvider;
  static late HRProvider _hrProvider;
  static late RoleProvider _roleProvider;

  static void initialize() {
    // Data layer
    final storageService = StorageService();
    final apiService = ApiService();
    final payrollApiService = PayrollApiService();
    final employeeApiService = EmployeeApiService();
    final userApiService = UserApiService();
    final roleApiService = RoleApiService(baseUrl: 'https://localhost:7027/api');
    
    // Repositories
    _authRepository = AuthRepositoryImpl(
      apiService: apiService,
      storageService: storageService,
    );
    _payrollRepository = PayrollRepositoryImpl(
      payrollApiService: payrollApiService,
      storageService: storageService,
    );
    _employeeRepository = EmployeeRepositoryImpl(
      employeeApiService: employeeApiService,
      storageService: storageService,
    );
    _userRepository = UserRepositoryImpl(
      userApiService: userApiService,
      storageService: storageService,
    );
    _roleRepository = RoleRepositoryImpl(
      roleApiService: roleApiService,
      storageService: storageService,
    );
    
    // Use cases
    _loginUseCase = LoginUseCase(_authRepository);
    _logoutUseCase = LogoutUseCase(_authRepository);
    _getCurrentUserUseCase = GetCurrentUserUseCase(_authRepository);
    _getSalariesUseCase = GetSalariesUseCase(_payrollRepository);
    _setSalaryUseCase = SetSalaryUseCase(_payrollRepository);
    _getMySalaryUseCase = GetMySalaryUseCase(_payrollRepository);
    _getEmployeesUseCase = GetEmployeesUseCase(_employeeRepository);
    _createEmployeeUseCase = CreateEmployeeUseCase(_employeeRepository);
    _updateEmployeeUseCase = UpdateEmployeeUseCase(_employeeRepository);
    _getUsersUseCase = GetUsersUseCase(_userRepository);
    _getUserUseCase = GetUserUseCase(_userRepository);
    _createUserUseCase = CreateUserUseCase(_userRepository);
    _updateUserUseCase = UpdateUserUseCase(_userRepository);
    _deleteUserUseCase = DeleteUserUseCase(_userRepository);
    _getRolesUseCase = GetRolesUseCase(_roleRepository);
    _getPermissionsUseCase = GetPermissionsUseCase(_roleRepository);
    _addPermissionToRoleUseCase = AddPermissionToRoleUseCase(_roleRepository);
    _removePermissionFromRoleUseCase = RemovePermissionFromRoleUseCase(_roleRepository);
    
    // Providers
    _authProvider = AuthProvider(
      loginUseCase: _loginUseCase,
      logoutUseCase: _logoutUseCase,
      getCurrentUserUseCase: _getCurrentUserUseCase,
    );
    _payrollProvider = PayrollProvider(
      getSalariesUseCase: _getSalariesUseCase,
      setSalaryUseCase: _setSalaryUseCase,
      getMySalaryUseCase: _getMySalaryUseCase,
    );
    _hrProvider = HRProvider(
      getEmployeesUseCase: _getEmployeesUseCase,
      createEmployeeUseCase: _createEmployeeUseCase,
      updateEmployeeUseCase: _updateEmployeeUseCase,
      getUsersUseCase: _getUsersUseCase,
      getUserUseCase: _getUserUseCase,
      createUserUseCase: _createUserUseCase,
      updateUserUseCase: _updateUserUseCase,
      deleteUserUseCase: _deleteUserUseCase,
    );
    _roleProvider = RoleProvider(
      getRolesUseCase: _getRolesUseCase,
      getPermissionsUseCase: _getPermissionsUseCase,
      addPermissionToRoleUseCase: _addPermissionToRoleUseCase,
      removePermissionFromRoleUseCase: _removePermissionFromRoleUseCase,
    );
  }

  static AuthProvider get authProvider => _authProvider;
  static PayrollProvider get payrollProvider => _payrollProvider;
  static HRProvider get hrProvider => _hrProvider;
  static RoleProvider get roleProvider => _roleProvider;
}
