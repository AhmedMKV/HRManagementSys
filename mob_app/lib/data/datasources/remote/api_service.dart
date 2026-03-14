import 'dart:convert';
import 'dart:io';
import 'dart:convert' as convert;
import 'package:http/http.dart' as http;
import '../../../core/constants.dart';
import '../../../core/exceptions.dart';
import '../../models/login_models.dart';
import '../../models/employee_models.dart';

class ApiService {
  final http.Client _client;
  String? _token;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  void setToken(String token) {
    _token = token;
  }

  List<String> extractPermissionsFromToken() {
    if (_token == null || _token!.isEmpty) return [];
    
    try {
      String token = _token!;
      if (token.startsWith('Bearer ')) {
        token = token.substring(7);
      }
      
      final parts = token.split('.');
      if (parts.length != 3) return [];
      
      final payload = convert.jsonDecode(
        convert.utf8.decode(convert.base64Url.decode(base64Url.normalize(parts[1])))
      );
      
      final permissions = payload['permission'] as List<dynamic>? ?? [];
      return permissions.cast<String>();
    } catch (e) {
      return [];
    }
  }

  Map<String, String> _getHeaders({bool requiresAuth = true}) {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (requiresAuth && _token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }

    return headers;
  }

  Future<T> _handleRequest<T>(
    Future<http.Response> Function() request,
    T Function(dynamic) fromJson,
  ) async {
    try {
      final response = await request()
          .timeout(AppConstants.connectTimeout);

      switch (response.statusCode) {
        case 200:
        case 201:
          final responseBody = json.decode(response.body);
          return fromJson(responseBody);
        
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
            'Forbidden - You don\'t have permission',
            code: '403',
          );
        
        case 404:
          throw ServerException(
            'Not found',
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
    } on SocketException {
      throw const NetworkException(
        'No internet connection',
        code: 'NETWORK_ERROR',
      );
    } on HttpException {
      throw const NetworkException(
        'HTTP error occurred',
        code: 'HTTP_ERROR',
      );
    } catch (e) {
      if (e is AppException) rethrow;
      throw NetworkException(
        'Network error: ${e.toString()}',
        code: 'UNKNOWN_NETWORK_ERROR',
      );
    }
  }

  Future<LoginResponse> login(LoginRequest request) async {
    return _handleRequest(
      () => _client.post(
        Uri.parse('${AppConstants.baseUrl}${AppConstants.loginEndpoint}'),
        headers: _getHeaders(requiresAuth: false),
        body: json.encode(request.toJson()),
      ),
      (json) => LoginResponse.fromJson(json),
    );
  }

  Future<ApiResponse<EmployeeInfo>> getMyInfo() async {
    final response = await _client.get(
      Uri.parse('${AppConstants.baseUrl}${AppConstants.myInfoEndpoint}'),
      headers: _getHeaders(),
    ).timeout(AppConstants.connectTimeout);

    switch (response.statusCode) {
      case 200:
      case 201:
        final responseBody = json.decode(response.body);
        return ApiResponse<EmployeeInfo>.fromJson(
          responseBody,
          (json) => EmployeeInfo.fromJson(json as Map<String, dynamic>),
        );
      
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
          'Forbidden - You don\'t have permission',
          code: '403',
        );
      
      case 404:
        throw ServerException(
          'Not found',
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
