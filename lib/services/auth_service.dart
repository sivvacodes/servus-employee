import 'dart:convert';
//import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/employee.dart';
import '../core/constants.dart';

class AuthService {
  Future<Employee> login(String email, String password) async {
    // For now, use mock data - replace with real API call
    await Future.delayed(const Duration(seconds: 1));
    
    // Mock successful login
    final mockEmployee = Employee(
      id: 'emp_001',
      name: 'John Doe',
      email: email,
      role: 'technician',
      phone: '+1234567890',
      profileImage: null,
      token: 'mock_jwt_token_12345',
    );
    
    // Save to local storage
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(StorageKeys.employeeData, jsonEncode(mockEmployee.toJson()));
    await prefs.setString(StorageKeys.authToken, mockEmployee.token!);
    
    return mockEmployee;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(StorageKeys.authToken);
    await prefs.remove(StorageKeys.employeeData);
  }

  Future<Employee?> getCurrentEmployee() async {
    final prefs = await SharedPreferences.getInstance();
    final employeeJson = prefs.getString(StorageKeys.employeeData);
    
    if (employeeJson != null) {
      final Map<String, dynamic> data = jsonDecode(employeeJson);
      return Employee.fromJson(data);
    }
    
    return null;
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(StorageKeys.authToken) != null;
  }
}