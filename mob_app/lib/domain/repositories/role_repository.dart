import '../../data/models/user_models.dart';

abstract class RoleRepository {
  Future<List<HRRole>> getRoles();
  Future<List<HRPermission>> getPermissions();
  Future<void> addPermissionToRole(int roleId, int permissionId);
  Future<void> removePermissionFromRole(int roleId, int permissionId);
}
