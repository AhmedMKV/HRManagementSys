import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../core/constants.dart';
import '../../../core/exceptions.dart';
import '../../models/hr_employee_models.dart';

class EmployeeApiService {
  final http.Client _client;
  String? _token;

  EmployeeApiService({http.Client? client}) : _client = client ?? http.Client();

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

  Future<List<HREmployee>> getEmployees() async {
    final response = await _client.get(
      Uri.parse('${AppConstants.baseUrl}/employee'),
      headers: _getHeaders(),
    ).timeout(AppConstants.connectTimeout);

    switch (response.statusCode) {
      case 200:
      case 201:
        final responseBody = json.decode(response.body);
        final List<dynamic> employeeList = responseBody['data'];
        return employeeList.map((json) => HREmployee.fromJson(json)).toList();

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
          'Forbidden - You don\'t have permission to view employees',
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

  Future<HREmployee> createEmployee(CreateEmployeeRequest request) async {
    final response = await _client.post(
      Uri.parse('${AppConstants.baseUrl}/employee'),
      headers: _getHeaders(),
      body: json.encode(request.toJson()),
    ).timeout(AppConstants.connectTimeout);

    switch (response.statusCode) {
      case 200:
      case 201:
        final responseBody = json.decode(response.body);
        return HREmployee.fromJson(responseBody['data']);

      case 400:
        final errorBody = json.decode(response.body);
        throw ValidationException(
          errorBody['message'] ?? 'Invalid employee data',
          code: '400',
        );

      case 401:
        throw const AuthenticationException(
          'Unauthorized - Please login again',
          code: '401',
        );

      case 403:
        throw const AuthorizationException(
          'Forbidden - You don\'t have permission to create employees',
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

  Future<HREmployee> updateEmployee(int employeeId, UpdateEmployeeRequest request) async {
    final response = await _client.put(
      Uri.parse('${AppConstants.baseUrl}/employee/$employeeId'),
      headers: _getHeaders(),
      body: json.encode(request.toJson()),
    ).timeout(AppConstants.connectTimeout);

    switch (response.statusCode) {
      case 200:
      case 201:
        final responseBody = json.decode(response.body);
        final employeeData = responseBody['data'] ?? responseBody;
        if (employeeData == null) {
          throw ServerException(
            'Invalid response format - missing employee data',
            code: '500',
          );
        }
        return HREmployee.fromJson(employeeData);

      case 400:
        final errorBody = json.decode(response.body);
        throw ValidationException(
          errorBody['message'] ?? 'Invalid employee data',
          code: '400',
        );

      case 401:
        throw const AuthenticationException(
          'Unauthorized - Please login again',
          code: '401',
        );

      case 403:
        throw const AuthorizationException(
          'Forbidden - You don\'t have permission to edit employees',
          code: '403',
        );

      case 404:
        throw ServerException(
          'Employee not found',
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
