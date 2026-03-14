import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/local/storage_service.dart';
import '../datasources/remote/api_service.dart';
import '../models/login_models.dart';
import '../../../core/exceptions.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiService _apiService;
  final StorageService _storageService;

  AuthRepositoryImpl({
    required ApiService apiService,
    required StorageService storageService,
  })  : _apiService = apiService,
        _storageService = storageService;

  @override
  Future<User> login(String username, String password) async {
    try {
      final loginRequest = LoginRequest(
        username: username,
        password: password,
      );

      final loginResponse = await _apiService.login(loginRequest);
      
      await _storageService.storeToken(loginResponse.token);
      _apiService.setToken(loginResponse.token);

      final user = User(
        id: 0, 
        username: loginResponse.username,
        email: loginResponse.email,
        token: loginResponse.token,
        permissions: _apiService.extractPermissionsFromToken(), 
      );

      // Store user data
      await _storageService.storeUserData(
        loginResponse.toJson().toString(),
      );

      return user;
    } on AppException {
      rethrow;
    } catch (e) {
      throw NetworkException('Login failed: ${e.toString()}');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _storageService.clearAll();
      _apiService.setToken('');
    } catch (e) {
      throw CacheException('Logout failed: ${e.toString()}');
    }
  }

  @override
  Future<String?> getToken() async {
    return await _storageService.getToken();
  }

  @override
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  @override
  Future<User?> getCurrentUser() async {
    try {
      final token = await getToken();
      if (token == null || token.isEmpty) return null;

      _apiService.setToken(token);
      
      // Get employee info
      final response = await _apiService.getMyInfo();
      final employeeInfo = response.data!;

      // Get permissions from JWT token as primary source
      final permissions = _apiService.extractPermissionsFromToken();

      return User(
        id: employeeInfo.id,
        username: employeeInfo.username ?? '',
        email: employeeInfo.email,
        token: token,
        firstName: employeeInfo.firstName,
        lastName: employeeInfo.lastName,
        phoneNumber: employeeInfo.phoneNumber,
        department: employeeInfo.department,
        jobTitle: employeeInfo.jobTitle,
        permissions: permissions.isNotEmpty ? permissions : employeeInfo.permissions, 
      );
    } on AppException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to get current user: ${e.toString()}');
    }
  }
}
