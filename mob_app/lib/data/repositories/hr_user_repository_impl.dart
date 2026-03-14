import '../../domain/entities/hr_user.dart';
import '../../domain/repositories/hr_user_repository.dart';
import '../datasources/remote/user_api_service.dart';
import '../datasources/local/storage_service.dart';
import '../models/user_models.dart';
import '../../../core/exceptions.dart';

class UserRepositoryImpl implements UserRepository {
  final UserApiService _userApiService;
  final StorageService _storageService;

  UserRepositoryImpl({
    required UserApiService userApiService,
    required StorageService storageService,
  })  : _userApiService = userApiService,
        _storageService = storageService;

  @override
  Future<List<HRUserEntity>> getUsers() async {
    try {
      final token = await _storageService.getToken();
      if (token != null) {
        _userApiService.setToken(token);
      }

      final users = await _userApiService.getUsers();

      return users.map((user) => HRUserEntity(
        id: user.id,
        username: user.username,
        email: user.email,
        firstName: user.firstName,
        lastName: user.lastName,
        isActive: user.isActive,
        roles: (user.roles ?? []).map((role) => HRRoleEntity(
          id: role.id,
          name: role.name,
          description: role.description,
          permissions: role.permissions?.map((permission) => HRPermissionEntity(
            id: permission.id,
            name: permission.name,
            description: permission.description,
          )).toList(),
        )).toList(),
      )).toList();
    } on AppException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to get users: ${e.toString()}');
    }
  }

  @override
  Future<HRUserEntity> getUser(int userId) async {
    try {
      final token = await _storageService.getToken();
      if (token != null) {
        _userApiService.setToken(token);
      }

      final user = await _userApiService.getUser(userId);

      return HRUserEntity(
        id: user.id,
        username: user.username,
        email: user.email,
        firstName: user.firstName,
        lastName: user.lastName,
        isActive: user.isActive,
        roles: (user.roles ?? []).map((role) => HRRoleEntity(
          id: role.id,
          name: role.name,
          description: role.description,
          permissions: role.permissions?.map((permission) => HRPermissionEntity(
            id: permission.id,
            name: permission.name,
            description: permission.description,
          )).toList(),
        )).toList(),
      );
    } on AppException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to get user: ${e.toString()}');
    }
  }

  @override
  Future<HRUserEntity> createUser(CreateUserParams params) async {
    try {
      final token = await _storageService.getToken();
      if (token != null) {
        _userApiService.setToken(token);
      }

      final request = CreateUserRequest(
        username: params.username,
        email: params.email,
        passwordHash: params.password, 
        firstName: params.firstName,
        lastName: params.lastName,
        roleIds: params.roleIds,
      );

      final user = await _userApiService.createUser(request);

      return HRUserEntity(
        id: user.id,
        username: user.username,
        email: user.email,
        firstName: user.firstName,
        lastName: user.lastName,
        isActive: user.isActive,
        roles: (user.roles ?? []).map((role) => HRRoleEntity(
          id: role.id,
          name: role.name,
          description: role.description,
          permissions: role.permissions?.map((permission) => HRPermissionEntity(
            id: permission.id,
            name: permission.name,
            description: permission.description,
          )).toList(),
        )).toList(),
      );
    } on AppException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to create user: ${e.toString()}');
    }
  }

  @override
  Future<HRUserEntity> updateUser(int userId, UpdateUserParams params) async {
    try {
      final token = await _storageService.getToken();
      if (token != null) {
        _userApiService.setToken(token);
      }

      final bool isActive = params.isActive ?? (await getUser(userId)).isActive;

      final request = UpdateUserRequest(
        username: params.username,
        email: params.email,
        firstName: params.firstName,
        lastName: params.lastName,
        isActive: isActive,
        roleIds: params.roleIds,
      );

      final user = await _userApiService.updateUser(userId, request);

      return HRUserEntity(
        id: user.id,
        username: user.username,
        email: user.email,
        firstName: user.firstName,
        lastName: user.lastName,
        isActive: user.isActive,
        roles: (user.roles ?? []).map((role) => HRRoleEntity(
          id: role.id,
          name: role.name,
          description: role.description,
          permissions: role.permissions?.map((permission) => HRPermissionEntity(
            id: permission.id,
            name: permission.name,
            description: permission.description,
          )).toList(),
        )).toList(),
      );
    } on AppException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to update user: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteUser(int userId) async {
    try {
      final token = await _storageService.getToken();
      if (token != null) {
        _userApiService.setToken(token);
      }

      await _userApiService.deleteUser(userId);
    } on AppException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to delete user: ${e.toString()}');
    }
  }
}
