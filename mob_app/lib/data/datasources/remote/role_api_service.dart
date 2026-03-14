import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../core/exceptions.dart';
import '../../models/user_models.dart';

class RoleApiService {
  final String baseUrl;
  String? _token;

  RoleApiService({required this.baseUrl});

  void setToken(String token) {
    _token = token;
  }

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        if (_token != null) 'Authorization': 'Bearer $_token',
      };

  Future<List<HRRole>> getRoles() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/role'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        if (responseData['data'] != null) {
          final roles = (responseData['data'] as List<dynamic>)
              .map((role) => HRRole.fromJson(role as Map<String, dynamic>))
              .toList();
          return roles;
        } else {
          return [];
        }
      } else if (response.statusCode == 401) {
        throw const AuthenticationException('Unauthorized access');
      } else if (response.statusCode == 403) {
        throw const AuthorizationException('Insufficient permissions');
      } else {
        throw ServerException('Failed to load roles: ${response.statusCode}');
      }
    } catch (e) {
      if (e is AppException) rethrow;
      throw NetworkException('Network error while loading roles: $e');
    }
  }

  Future<List<HRPermission>> getPermissions() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/role/permissions'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        if (responseData['data'] != null) {
          final permissions = (responseData['data'] as List<dynamic>)
              .map((permission) => HRPermission.fromJson(permission as Map<String, dynamic>))
              .toList();
          return permissions;
        } else {
          return [];
        }
      } else if (response.statusCode == 401) {
        throw const AuthenticationException('Unauthorized access');
      } else if (response.statusCode == 403) {
        throw const AuthorizationException('Insufficient permissions');
      } else {
        throw ServerException('Failed to load permissions: ${response.statusCode}');
      }
    } catch (e) {
      if (e is AppException) rethrow;
      throw NetworkException('Network error while loading permissions: $e');
    }
  }

  Future<void> addPermissionToRole(int roleId, int permissionId) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/role/$roleId/permissions/$permissionId'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        return;
      } else if (response.statusCode == 400) {
        final responseData = json.decode(response.body);
        throw ValidationException(responseData['message'] ?? 'Bad request');
      } else if (response.statusCode == 401) {
        throw const AuthenticationException('Unauthorized access');
      } else if (response.statusCode == 403) {
        throw const AuthorizationException('Insufficient permissions');
      } else if (response.statusCode == 404) {
        final responseData = json.decode(response.body);
        throw ServerException(responseData['message'] ?? 'Role or permission not found');
      } else {
        throw ServerException('Failed to add permission to role: ${response.statusCode}');
      }
    } catch (e) {
      if (e is AppException) rethrow;
      throw NetworkException('Network error while adding permission to role: $e');
    }
  }

  Future<void> removePermissionFromRole(int roleId, int permissionId) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/role/$roleId/permissions/$permissionId'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        return;
      } else if (response.statusCode == 400) {
        final responseData = json.decode(response.body);
        throw ValidationException(responseData['message'] ?? 'Bad request');
      } else if (response.statusCode == 401) {
        throw const AuthenticationException('Unauthorized access');
      } else if (response.statusCode == 403) {
        throw const AuthorizationException('Insufficient permissions');
      } else if (response.statusCode == 404) {
        final responseData = json.decode(response.body);
        throw ServerException(responseData['message'] ?? 'Role does not have this permission');
      } else {
        throw ServerException('Failed to remove permission from role: ${response.statusCode}');
      }
    } catch (e) {
      if (e is AppException) rethrow;
      throw NetworkException('Network error while removing permission from role: $e');
    }
  }
}
