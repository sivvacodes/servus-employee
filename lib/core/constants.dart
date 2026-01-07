class AppConstants {
  static const String appName = 'Employee Portal';
  
  // API Endpoints (Update with your backend URL)
  static const String baseUrl = 'https://your-api.com/api';
  static const String loginEndpoint = '/employees/login';
}

class RouteNames {
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String reviews = '/reviews';
  static const String messages = '/messages';
  static const String profile = '/profile';
}

class StorageKeys {
  static const String authToken = 'auth_token';
  static const String employeeData = 'employee_data';
}