import 'package:flutter/foundation.dart';
import 'package:mob_app/data/models/user_models.dart';
import 'package:mob_app/domain/usecases/role_usecases.dart';

class RoleProvider extends ChangeNotifier {
  final GetRolesUseCase _getRolesUseCase;
  final GetPermissionsUseCase _getPermissionsUseCase;
  final AddPermissionToRoleUseCase _addPermissionToRoleUseCase;
  final RemovePermissionFromRoleUseCase _removePermissionFromRoleUseCase;

  RoleProvider({
    required GetRolesUseCase getRolesUseCase,
    required GetPermissionsUseCase getPermissionsUseCase,
    required AddPermissionToRoleUseCase addPermissionToRoleUseCase,
    required RemovePermissionFromRoleUseCase removePermissionFromRoleUseCase,
  })  : _getRolesUseCase = getRolesUseCase,
        _getPermissionsUseCase = getPermissionsUseCase,
        _addPermissionToRoleUseCase = addPermissionToRoleUseCase,
        _removePermissionFromRoleUseCase = removePermissionFromRoleUseCase;

  List<HRRole> _roles = [];
  List<HRPermission> _permissions = [];
  bool _rolesLoading = false;
  bool _permissionsLoading = false;
  String? _rolesError;
  String? _permissionsError;

  List<HRRole> get roles => _roles;
  List<HRPermission> get permissions => _permissions;
  bool get rolesLoading => _rolesLoading;
  bool get permissionsLoading => _permissionsLoading;
  String? get rolesError => _rolesError;
  String? get permissionsError => _permissionsError;

  void _setRolesLoading(bool loading) {
    _rolesLoading = loading;
    notifyListeners();
  }

  void _setPermissionsLoading(bool loading) {
    _permissionsLoading = loading;
    notifyListeners();
  }

  void _setRolesError(String? error) {
    _rolesError = error;
    notifyListeners();
  }

  void _setPermissionsError(String? error) {
    _permissionsError = error;
    notifyListeners();
  }

  void _clearRolesError() {
    _rolesError = null;
    notifyListeners();
  }

  void _clearPermissionsError() {
    _permissionsError = null;
    notifyListeners();
  }

  Future<void> getRoles() async {
    _setRolesLoading(true);
    _clearRolesError();

    try {
      _roles = await _getRolesUseCase.execute();
      notifyListeners();
    } catch (e) {
      _setRolesError(e.toString());
    } finally {
      _setRolesLoading(false);
    }
  }

  Future<void> getPermissions() async {
    _setPermissionsLoading(true);
    _clearPermissionsError();

    try {
      _permissions = await _getPermissionsUseCase.execute();
      notifyListeners();
    } catch (e) {
      _setPermissionsError(e.toString());
    } finally {
      _setPermissionsLoading(false);
    }
  }

  Future<bool> addPermissionToRole(int roleId, int permissionId) async {
    try {
      await _addPermissionToRoleUseCase.execute(roleId, permissionId);

      // Refresh roles to get updated data
      await getRoles();
      return true;
    } catch (e) {
      _setRolesError(e.toString());
      return false;
    }
  }

  Future<bool> removePermissionFromRole(int roleId, int permissionId) async {
    try {
      await _removePermissionFromRoleUseCase.execute(roleId, permissionId);

      // Refresh roles to get updated data
      await getRoles();
      return true;
    } catch (e) {
      _setRolesError(e.toString());
      return false;
    }
  }

  // Helper method to check if a role has a specific permission
  bool roleHasPermission(int roleId, int permissionId) {
    final role = _roles.firstWhere(
      (r) => r.id == roleId,
      orElse: () => HRRole(id: 0, name: '', description: '', permissions: []),
    );
    return role.permissions?.any((p) => p.id == permissionId) ?? false;
  }

  // Helper method to get role by ID
  HRRole? getRoleById(int roleId) {
    try {
      return _roles.firstWhere((role) => role.id == roleId);
    } catch (e) {
      return null;
    }
  }

  // Helper method to get permission by ID
  HRPermission? getPermissionById(int permissionId) {
    try {
      return _permissions.firstWhere((permission) => permission.id == permissionId);
    } catch (e) {
      return null;
    }
  }
}
