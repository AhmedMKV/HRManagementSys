class AppConstants {
  // API Configuration
  static const String baseUrl = 'https://localhost:7027/api'; // Updated to match backend URL
  static const String loginEndpoint = '/auth/login';
  static const String myInfoEndpoint = '/employee/my-info';
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  
  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);
}
