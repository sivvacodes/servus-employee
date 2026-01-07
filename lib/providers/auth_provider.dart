import 'package:flutter/material.dart';
import '../models/employee.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  Employee? _currentEmployee;
  bool _isLoading = false;
  String? _errorMessage;

  Employee? get currentEmployee => _currentEmployee;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentEmployee != null;
  String? get errorMessage => _errorMessage;

  final AuthService _authService = AuthService();

  AuthProvider() {
    _loadCurrentEmployee();
  }

  Future<void> _loadCurrentEmployee() async {
    try {
      _currentEmployee = await _authService.getCurrentEmployee();
      notifyListeners();
    } catch (e) {
      print('Error loading employee: $e');
    }
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final employee = await _authService.login(email, password);
      _currentEmployee = employee;
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Login failed. Please check your credentials.';
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    _currentEmployee = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}