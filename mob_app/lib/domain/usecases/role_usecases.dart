import '../../data/models/user_models.dart';
import '../repositories/role_repository.dart';

class GetRolesUseCase {
  final RoleRepository _roleRepository;

  GetRolesUseCase(this._roleRepository);

  Future<List<HRRole>> execute() async {
    return await _roleRepository.getRoles();
  }
}

class GetPermissionsUseCase {
  final RoleRepository _roleRepository;

  GetPermissionsUseCase(this._roleRepository);

  Future<List<HRPermission>> execute() async {
    return await _roleRepository.getPermissions();
  }
}

class AddPermissionToRoleUseCase {
  final RoleRepository _roleRepository;

  AddPermissionToRoleUseCase(this._roleRepository);

  Future<void> execute(int roleId, int permissionId) async {
    if (roleId <= 0) {
      throw ArgumentError('Invalid role ID');
    }
    if (permissionId <= 0) {
      throw ArgumentError('Invalid permission ID');
    }

    return await _roleRepository.addPermissionToRole(roleId, permissionId);
  }
}

class RemovePermissionFromRoleUseCase {
  final RoleRepository _roleRepository;

  RemovePermissionFromRoleUseCase(this._roleRepository);

  Future<void> execute(int roleId, int permissionId) async {
    if (roleId <= 0) {
      throw ArgumentError('Invalid role ID');
    }
    if (permissionId <= 0) {
      throw ArgumentError('Invalid permission ID');
    }

    return await _roleRepository.removePermissionFromRole(roleId, permissionId);
  }
}
