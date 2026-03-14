import 'package:flutter/foundation.dart';
import '../../domain/entities/hr_employee.dart';
import '../../domain/entities/hr_user.dart';
import '../../domain/usecases/hr_employee_usecases.dart';
import '../../domain/usecases/hr_user_usecases.dart';
import '../../../core/exceptions.dart';

class HRProvider extends ChangeNotifier {
  final GetEmployeesUseCase _getEmployeesUseCase;
  final CreateEmployeeUseCase _createEmployeeUseCase;
  final UpdateEmployeeUseCase _updateEmployeeUseCase;
  final GetUsersUseCase _getUsersUseCase;
  final GetUserUseCase _getUserUseCase;
  final CreateUserUseCase _createUserUseCase;
  final UpdateUserUseCase _updateUserUseCase;
  final DeleteUserUseCase _deleteUserUseCase;

  HRProvider({
    required GetEmployeesUseCase getEmployeesUseCase,
    required CreateEmployeeUseCase createEmployeeUseCase,
    required UpdateEmployeeUseCase updateEmployeeUseCase,
    required GetUsersUseCase getUsersUseCase,
    required GetUserUseCase getUserUseCase,
    required CreateUserUseCase createUserUseCase,
    required UpdateUserUseCase updateUserUseCase,
    required DeleteUserUseCase deleteUserUseCase,
  })  : _getEmployeesUseCase = getEmployeesUseCase,
        _createEmployeeUseCase = createEmployeeUseCase,
        _updateEmployeeUseCase = updateEmployeeUseCase,
        _getUsersUseCase = getUsersUseCase,
        _getUserUseCase = getUserUseCase,
        _createUserUseCase = createUserUseCase,
        _updateUserUseCase = updateUserUseCase,
        _deleteUserUseCase = deleteUserUseCase;

  // Employee state
  List<HREmployeeEntity> _employees = [];
  bool _isLoadingEmployees = false;
  String? _employeesError;

  // User state
  List<HRUserEntity> _users = [];
  bool _isLoadingUsers = false;
  String? _usersError;

  // Getters
  List<HREmployeeEntity> get employees => _employees;
  bool get isLoadingEmployees => _isLoadingEmployees;
  String? get employeesError => _employeesError;

  List<HRUserEntity> get users => _users;
  bool get isLoadingUsers => _isLoadingUsers;
  String? get usersError => _usersError;

  // Employee operations
  Future<void> getEmployees() async {
    _setEmployeesLoading(true);
    _clearEmployeesError();

    try {
      _employees = await _getEmployeesUseCase.execute();
      notifyListeners();
    } on AuthorizationException catch (e) {
      _setEmployeesError(e.message);
    } on NetworkException catch (e) {
      _setEmployeesError(e.message);
    } on ServerException catch (e) {
      _setEmployeesError(e.message);
    } catch (e) {
      _setEmployeesError('An unexpected error occurred while loading employees');
    } finally {
      _setEmployeesLoading(false);
    }
  }

  Future<void> createEmployee(CreateEmployeeParams params) async {
    _setEmployeesLoading(true);
    _clearEmployeesError();

    try {
      final newEmployee = await _createEmployeeUseCase.execute(params);
      _employees.add(newEmployee);
      notifyListeners();
    } on AuthorizationException catch (e) {
      _setEmployeesError(e.message);
    } on NetworkException catch (e) {
      _setEmployeesError(e.message);
    } on ServerException catch (e) {
      _setEmployeesError(e.message);
    } on ValidationException catch (e) {
      _setEmployeesError(e.message);
    } on ArgumentError catch (e) {
      _setEmployeesError(e.message);
    } catch (e) {
      _setEmployeesError('An unexpected error occurred while creating employee');
    } finally {
      _setEmployeesLoading(false);
    }
  }

  Future<void> updateEmployee(int employeeId, UpdateEmployeeParams params) async {
    _setEmployeesLoading(true);
    _clearEmployeesError();

    try {
      final updatedEmployee = await _updateEmployeeUseCase.execute(employeeId, params);

      final index = _employees.indexWhere((e) => e.id == employeeId);
      if (index != -1) {
        _employees[index] = updatedEmployee;
        notifyListeners();
      }
    } on AuthorizationException catch (e) {
      _setEmployeesError(e.message);
    } on NetworkException catch (e) {
      _setEmployeesError(e.message);
    } on ServerException catch (e) {
      _setEmployeesError(e.message);
    } on ValidationException catch (e) {
      _setEmployeesError(e.message);
    } on ArgumentError catch (e) {
      _setEmployeesError(e.message);
    } catch (e) {
      _setEmployeesError('An unexpected error occurred while updating employee');
    } finally {
      _setEmployeesLoading(false);
    }
  }

  // User operations
  Future<void> getUsers() async {
    _setUsersLoading(true);
    _clearUsersError();

    try {
      _users = await _getUsersUseCase.execute();
      notifyListeners();
    } on AuthorizationException catch (e) {
      _setUsersError(e.message);
    } on NetworkException catch (e) {
      _setUsersError(e.message);
    } on ServerException catch (e) {
      _setUsersError(e.message);
    } catch (e) {
      _setUsersError('An unexpected error occurred while loading users');
    } finally {
      _setUsersLoading(false);
    }
  }

  Future<void> createUser(CreateUserParams params) async {
    _setUsersLoading(true);
    _clearUsersError();

    try {
      final newUser = await _createUserUseCase.execute(params);
      _users.add(newUser);
      notifyListeners();
      
      // Refresh the users list to ensure UI shows updated data
      await getUsers();
    } on AuthorizationException catch (e) {
      _setUsersError(e.message);
    } on NetworkException catch (e) {
      _setUsersError(e.message);
    } on ServerException catch (e) {
      _setUsersError(e.message);
    } on ValidationException catch (e) {
      _setUsersError(e.message);
    } on ArgumentError catch (e) {
      _setUsersError(e.message);
    } catch (e) {
      _setUsersError('An unexpected error occurred while creating user');
    } finally {
      _setUsersLoading(false);
    }
  }

  Future<void> updateUser(int userId, UpdateUserParams params) async {
    _setUsersLoading(true);
    _clearUsersError();

    try {
      final updatedUser = await _updateUserUseCase.execute(userId, params);

      final index = _users.indexWhere((u) => u.id == userId);
      if (index != -1) {
        _users[index] = updatedUser;
        notifyListeners();
      }
    } on AuthorizationException catch (e) {
      _setUsersError(e.message);
    } on NetworkException catch (e) {
      _setUsersError(e.message);
    } on ServerException catch (e) {
      _setUsersError(e.message);
    } on ValidationException catch (e) {
      _setUsersError(e.message);
    } on ArgumentError catch (e) {
      _setUsersError(e.message);
    } catch (e) {
      _setUsersError('An unexpected error occurred while updating user');
    } finally {
      _setUsersLoading(false);
    }
  }

  Future<void> deleteUser(int userId) async {
    _setUsersLoading(true);
    _clearUsersError();

    try {
      await _deleteUserUseCase.execute(userId);
      _users.removeWhere((u) => u.id == userId);
      notifyListeners();
    } on AuthorizationException catch (e) {
      _setUsersError(e.message);
    } on NetworkException catch (e) {
      _setUsersError(e.message);
    } on ServerException catch (e) {
      _setUsersError(e.message);
    } on ArgumentError catch (e) {
      _setUsersError(e.message);
    } catch (e) {
      _setUsersError('An unexpected error occurred while deleting user');
    } finally {
      _setUsersLoading(false);
    }
  }

  // Helper methods for employee state
  void _setEmployeesLoading(bool loading) {
    _isLoadingEmployees = loading;
    notifyListeners();
  }

  void _setEmployeesError(String error) {
    _employeesError = error;
    notifyListeners();
  }

  void _clearEmployeesError() {
    _employeesError = null;
    notifyListeners();
  }

  // Helper methods for user state
  void _setUsersLoading(bool loading) {
    _isLoadingUsers = loading;
    notifyListeners();
  }

  void _setUsersError(String error) {
    _usersError = error;
    notifyListeners();
  }

  void _clearUsersError() {
    _usersError = null;
    notifyListeners();
  }

  // Clear errors
  void clearEmployeesError() {
    _clearEmployeesError();
  }

  void clearUsersError() {
    _clearUsersError();
  }
}
