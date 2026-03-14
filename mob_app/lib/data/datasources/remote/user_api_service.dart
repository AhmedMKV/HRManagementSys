import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../core/constants.dart';
import '../../../core/exceptions.dart';
import '../../models/user_models.dart';

class UserApiService {
  final http.Client _client;
  String? _token;

  UserApiService({http.Client? client}) : _client = client ?? http.Client();

  void setToken(String token) {
    _token = token;
  }

  Map<String, String> _getHeaders() {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }

    return headers;
  }

  Future<List<HRUser>> getUsers() async {
    final response = await _client.get(
      Uri.parse('${AppConstants.baseUrl}/user'),
      headers: _getHeaders(),
    ).timeout(AppConstants.connectTimeout);

    switch (response.statusCode) {
      case 200:
      case 201:
        final responseBody = json.decode(response.body);
        final List<dynamic> userList = responseBody['data'];
        return userList.map((json) => HRUser.fromJson(json)).toList();

      case 400:
        final errorBody = json.decode(response.body);
        throw ValidationException(
          errorBody['message'] ?? 'Bad request',
          code: '400',
        );

      case 401:
        throw const AuthenticationException(
          'Unauthorized - Please login again',
          code: '401',
        );

      case 403:
        throw const AuthorizationException(
          'Forbidden - You don\'t have permission to manage users',
          code: '403',
        );

      case 500:
        final errorBody = json.decode(response.body);
        throw ServerException(
          errorBody['message'] ?? 'Internal server error',
          code: '500',
        );

      default:
        throw ServerException(
          'Unexpected error: ${response.statusCode}',
          code: response.statusCode.toString(),
        );
    }
  }

  Future<HRUser> getUser(int userId) async {
    final response = await _client.get(
      Uri.parse('${AppConstants.baseUrl}/user/$userId'),
      headers: _getHeaders(),
    ).timeout(AppConstants.connectTimeout);

    switch (response.statusCode) {
      case 200:
      case 201:
        final responseBody = json.decode(response.body);
        return HRUser.fromJson(responseBody['data']);

      case 400:
        final errorBody = json.decode(response.body);
        throw ValidationException(
          errorBody['message'] ?? 'Bad request',
          code: '400',
        );

      case 401:
        throw const AuthenticationException(
          'Unauthorized - Please login again',
          code: '401',
        );

      case 403:
        throw const AuthorizationException(
          'Forbidden - You don\'t have permission to manage users',
          code: '403',
        );

      case 404:
        throw ServerException(
          'User not found',
          code: '404',
        );

      case 500:
        final errorBody = json.decode(response.body);
        throw ServerException(
          errorBody['message'] ?? 'Internal server error',
          code: '500',
        );

      default:
        throw ServerException(
          'Unexpected error: ${response.statusCode}',
          code: response.statusCode.toString(),
        );
    }
  }

  Future<HRUser> createUser(CreateUserRequest request) async {
    final response = await _client.post(
      Uri.parse('${AppConstants.baseUrl}/user'),
      headers: _getHeaders(),
      body: json.encode(request.toJson()),
    ).timeout(AppConstants.connectTimeout);

    switch (response.statusCode) {
      case 200:
      case 201:
        final responseBody = json.decode(response.body);
        if (responseBody['data'] == null) {
          throw ServerException(
            'Invalid response format - missing data',
            code: '500',
          );
        }
        return HRUser.fromJson(responseBody['data']);

      case 400:
        final errorBody = json.decode(response.body);
        throw ValidationException(
          errorBody['message'] ?? 'Invalid user data or username/email already exists',
          code: '400',
        );

      case 401:
        throw const AuthenticationException(
          'Unauthorized - Please login again',
          code: '401',
        );

      case 403:
        throw const AuthorizationException(
          'Forbidden - You don\'t have permission to manage users',
          code: '403',
        );

      case 500:
        final errorBody = json.decode(response.body);
        throw ServerException(
          errorBody['message'] ?? 'Internal server error',
          code: '500',
        );

      default:
        throw ServerException(
          'Unexpected error: ${response.statusCode}',
          code: response.statusCode.toString(),
        );
    }
  }

  Future<HRUser> updateUser(int userId, UpdateUserRequest request) async {
    final response = await _client.put(
      Uri.parse('${AppConstants.baseUrl}/user/$userId'),
      headers: _getHeaders(),
      body: json.encode(request.toJson()),
    ).timeout(AppConstants.connectTimeout);

    switch (response.statusCode) {
      case 200:
      case 201:
        final responseBody = json.decode(response.body);
        final userData = responseBody['data'] ?? responseBody;
        if (userData == null) {
          throw ServerException(
            'Invalid response format - missing user data',
            code: '500',
          );
        }
        return HRUser.fromJson(userData);

      case 400:
        final errorBody = json.decode(response.body);
        throw ValidationException(
          errorBody['message'] ?? 'Invalid user data or username/email already exists',
          code: '400',
        );

      case 401:
        throw const AuthenticationException(
          'Unauthorized - Please login again',
          code: '401',
        );

      case 403:
        throw const AuthorizationException(
          'Forbidden - You don\'t have permission to manage users',
          code: '403',
        );

      case 404:
        throw ServerException(
          'User not found',
          code: '404',
        );

      case 500:
        final errorBody = json.decode(response.body);
        throw ServerException(
          errorBody['message'] ?? 'Internal server error',
          code: '500',
        );

      default:
        throw ServerException(
          'Unexpected error: ${response.statusCode}',
          code: response.statusCode.toString(),
        );
    }
  }

  Future<void> deleteUser(int userId) async {
    final response = await _client.delete(
      Uri.parse('${AppConstants.baseUrl}/user/$userId'),
      headers: _getHeaders(),
    ).timeout(AppConstants.connectTimeout);

    switch (response.statusCode) {
      case 200:
      case 201:
      case 204:
        return; // Success

      case 400:
        final errorBody = json.decode(response.body);
        throw ValidationException(
          errorBody['message'] ?? 'Bad request',
          code: '400',
        );

      case 401:
        throw const AuthenticationException(
          'Unauthorized - Please login again',
          code: '401',
        );

      case 403:
        throw const AuthorizationException(
          'Forbidden - You don\'t have permission to manage users',
          code: '403',
        );

      case 404:
        throw ServerException(
          'User not found',
          code: '404',
        );

      case 500:
        final errorBody = json.decode(response.body);
        throw ServerException(
          errorBody['message'] ?? 'Internal server error',
          code: '500',
        );

      default:
        throw ServerException(
          'Unexpected error: ${response.statusCode}',
          code: response.statusCode.toString(),
        );
    }
  }
}
