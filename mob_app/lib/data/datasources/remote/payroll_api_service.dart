import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../core/constants.dart';
import '../../../core/exceptions.dart';
import '../../models/payroll_models.dart';

class PayrollApiService {
  final http.Client _client;
  String? _token;

  PayrollApiService({http.Client? client}) : _client = client ?? http.Client();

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

  Future<List<SalaryInfo>> getSalaries() async {
    final response = await _client.get(
      Uri.parse('${AppConstants.baseUrl}/payroll/salaries'),
      headers: _getHeaders(),
    ).timeout(AppConstants.connectTimeout);

    switch (response.statusCode) {
      case 200:
      case 201:
        final responseBody = json.decode(response.body);
        final List<dynamic> salaryList = responseBody['data'];
        return salaryList.map((json) => SalaryInfo.fromJson(json)).toList();
      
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
          'Forbidden - You don\'t have permission to view salaries',
          code: '403',
        );
      
      case 404:
        throw ServerException(
          'No salaries found',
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

  Future<void> setSalary(SetSalaryRequest request) async {
    final response = await _client.post(
      Uri.parse('${AppConstants.baseUrl}/payroll/set-salary'),
      headers: _getHeaders(),
      body: json.encode(request.toJson()),
    ).timeout(AppConstants.connectTimeout);

    switch (response.statusCode) {
      case 200:
      case 201:
        return; // Success
      
      case 400:
        final errorBody = json.decode(response.body);
        throw ValidationException(
          errorBody['message'] ?? 'Invalid salary data',
          code: '400',
        );
      
      case 401:
        throw const AuthenticationException(
          'Unauthorized - Please login again',
          code: '401',
        );
      
      case 403:
        throw const AuthorizationException(
          'Forbidden - You don\'t have permission to set salaries',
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

  Future<MySalaryInfo> getMySalary() async {
    final response = await _client.get(
      Uri.parse('${AppConstants.baseUrl}/payroll/my-salary'),
      headers: _getHeaders(),
    ).timeout(AppConstants.connectTimeout);

    switch (response.statusCode) {
      case 200:
      case 201:
        final responseBody = json.decode(response.body);
        return MySalaryInfo.fromJson(responseBody['data']);
      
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
      
      case 404:
        throw ServerException(
          'Salary information not found',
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
