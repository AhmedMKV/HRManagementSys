import 'package:mob_app/core/exceptions.dart';
import '../../data/datasources/local/storage_service.dart';
import 'package:mob_app/data/datasources/remote/role_api_service.dart';
import 'package:mob_app/data/models/user_models.dart';
import 'package:mob_app/domain/repositories/role_repository.dart';

class RoleRepositoryImpl implements RoleRepository {
  final RoleApiService _roleApiService;
  final StorageService _storageService;

  RoleRepositoryImpl({
    required RoleApiService roleApiService,
    required StorageService storageService,
  })  : _roleApiService = roleApiService,
        _storageService = storageService;

  Future<void> _setToken() async {
    final token = await _storageService.getToken();
    if (token != null) {
      _roleApiService.setToken(token);
    }
  }

  @override
  Future<List<HRRole>> getRoles() async {
    try {
      await _setToken();
      return await _roleApiService.getRoles();
    } catch (e) {
      if (e is AppException || e is NetworkException) {
        rethrow;
      }
      throw NetworkException('Failed to load roles: $e');
    }
  }

  @override
  Future<List<HRPermission>> getPermissions() async {
    try {
      await _setToken();
      return await _roleApiService.getPermissions();
    } catch (e) {
      if (e is AppException || e is NetworkException) {
        rethrow;
      }
      throw NetworkException('Failed to load permissions: $e');
    }
  }

  @override
  Future<void> addPermissionToRole(int roleId, int permissionId) async {
    try {
      await _setToken();
      await _roleApiService.addPermissionToRole(roleId, permissionId);
    } catch (e) {
      if (e is AppException || e is NetworkException) {
        rethrow;
      }
      throw NetworkException('Failed to add permission to role: $e');
    }
  }

  @override
  Future<void> removePermissionFromRole(int roleId, int permissionId) async {
    try {
      await _setToken();
      await _roleApiService.removePermissionFromRole(roleId, permissionId);
    } catch (e) {
      if (e is AppException || e is NetworkException) {
        rethrow;
      }
      throw NetworkException('Failed to remove permission from role: $e');
    }
  }
}
