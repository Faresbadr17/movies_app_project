import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:movies_app/features/auth/data/models/auth_model.dart';
import 'package:movies_app/features/auth/data/datasources/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthViewModel with ChangeNotifier {
  final AuthService _authService = AuthService();
  static const String _tokenKey = 'auth_token';
  static const String _userDataKey = 'user_data';
  String? userName;

  bool _isLoading = false;
  String? _errorMessage;
  String? _token;
  UserData? _currentUser;
  bool _isInitialized = false;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get token => _token;
  UserData? get currentUser => _currentUser;
  bool get isAuthenticated => _token != null && _token!.isNotEmpty;
  bool get isInitialized => _isInitialized;


  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      final savedToken = prefs.getString(_tokenKey);
      if (savedToken != null && savedToken.isNotEmpty) {
        _token = savedToken;
        _authService.setAuthToken(savedToken);
      }


      final userDataJson = prefs.getString(_userDataKey);
      if (userDataJson != null) {
        try {
          final userDataMap = jsonDecode(userDataJson) as Map<String, dynamic>;
          _currentUser = UserData.fromJson(userDataMap);
        } catch (e) {
          debugPrint('Error loading user data: $e');
        }
      }

      notifyListeners();
    } catch (e) {
      debugPrint('Error loading saved token: $e');
    } finally {
      _isInitialized = true;
      notifyListeners();
    }
  }


  Future<void> _saveToken(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_tokenKey, token);
    } catch (e) {
      debugPrint('Error saving token: $e');
    }
  }


  Future<void> _saveUserData(UserData userData) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userDataJson = jsonEncode(userData.toJson());
      await prefs.setString(_userDataKey, userDataJson);
    } catch (e) {
      debugPrint('Error saving user data: $e');
    }
  }


  Future<void> _removeToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_tokenKey);
      await prefs.remove(_userDataKey);
    } catch (e) {
      debugPrint('Error removing token: $e');
    }
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final request = LoginRequest(email: email, password: password);
      final response = await _authService.login(request);

      final token = response.data;
      if (token != null && token.isNotEmpty) {
        _token = token;
        _authService.setAuthToken(token);
        await _saveToken(token);


        try {
          final profileData = await _authService.getProfile();
          if (profileData['data'] != null) {
            final userData = UserData.fromJson(profileData['data']);
            _currentUser = userData;
            await _saveUserData(userData);
          }
        } catch (e) {
          debugPrint('Error fetching user profile: $e');

        }

        _isLoading = false;
        _errorMessage = null;
        notifyListeners();
        return true;
      } else {
        _isLoading = false;
        _errorMessage = 'Login failed: No token received';
        _token = null;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _token = null;
      await _removeToken();
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    _token = null;
    _currentUser = null;
    _errorMessage = null;
    _authService.clearAuthToken();
    await _removeToken();
    notifyListeners();
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
    required String phone,
    required int avaterId,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final request = RegisterRequest(
        name: name,
        email: email,
        password: password,
        confirmPassword: confirmPassword,
        phone: phone,
        avaterId: avaterId,
      );
      final response = await _authService.register(request);


      if (response.data != null) {
        _currentUser = response.data;
        await _saveUserData(response.data!);
      }

      _isLoading = false;
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> resetPassword(String oldPassword, String newPassword) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final request = ResetPasswordRequest(
        oldPassword: oldPassword,
        newPassword: newPassword,
      );
      await _authService.resetPassword(request);

      _isLoading = false;
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateProfile({
    required String email,
    required int avaterId,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _authService.updateProfile(email: email, avaterId: avaterId);


      try {
        final profileData = await _authService.getProfile();
        if (profileData['data'] != null) {
          final userData = UserData.fromJson(profileData['data']);
          _currentUser = userData;
          await _saveUserData(userData);
        }
      } catch (e) {
        debugPrint('Error fetching updated profile: $e');

        if (_currentUser != null) {
          _currentUser = UserData(
            email: email,
            password: _currentUser!.password,
            name: _currentUser!.name,
            phone: _currentUser!.phone,
            avaterId: avaterId,
            id: _currentUser!.id,
            createdAt: _currentUser!.createdAt,
            updatedAt: _currentUser!.updatedAt,
            v: _currentUser!.v,
          );
          await _saveUserData(_currentUser!);
        }
      }

      _isLoading = false;
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteProfile() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _authService.deleteProfile();


      _token = null;
      _currentUser = null;
      _authService.clearAuthToken();
      await _removeToken();

      _isLoading = false;
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
