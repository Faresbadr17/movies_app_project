import 'package:dio/dio.dart';
import 'package:movies_app/features/auth/data/models/auth_model.dart';

class AuthService {
  static const String baseUrl = 'https://route-movie-apis.vercel.app/';
  String? _authToken;

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      headers: {
        'Content-Type': 'application/json',
      },
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );


  String? get token => _authToken;


  void setAuthToken(String token) {
    _authToken = token;
    _updateAuthHeader();
  }


  void clearAuthToken() {
    _authToken = null;
    _updateAuthHeader();
  }


  void _updateAuthHeader() {
    if (_authToken != null && _authToken!.isNotEmpty) {
      _dio.options.headers['Authorization'] = 'Bearer $_authToken';
    } else {
      _dio.options.headers.remove('Authorization');
    }
  }

  Future<LoginResponse> login(LoginRequest request) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: request.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final loginResponse = LoginResponse.fromJson(response.data);

        if (loginResponse.data != null && loginResponse.data!.isNotEmpty) {
          setAuthToken(loginResponse.data!);
        }
        return loginResponse;
      } else if (response.statusCode == 401) {

        throw Exception(response.data['message'] ?? 'Password does not match');
      } else {
        throw Exception(response.data['message'] ?? 'Login failed');
      }
    } on DioException catch (e) {
      if (e.response != null) {

        final errorMessage = e.response?.data is Map
            ? (e.response?.data['message'] ?? 'Login failed')
            : 'Login failed';
        throw Exception(errorMessage);
      } else {

        throw Exception('Network error: ${e.message ?? 'Connection failed'}');
      }
    } catch (e) {
      if (e is Exception) {
        rethrow;
      }
      throw Exception('Unexpected error: ${e.toString()}');
    }
  }

  Future<RegisterResponse> register(RegisterRequest request) async {
    try {
      final response = await _dio.post(
        '/auth/register',
        data: request.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return RegisterResponse.fromJson(response.data);
      } else {
        throw Exception(response.data['message'] ?? 'Registration failed');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        final errorMessage = e.response?.data is Map
            ? (e.response?.data['message'] ?? 'Registration failed')
            : 'Registration failed';
        throw Exception(errorMessage.toString());
      } else {
        throw Exception('Network error: ${e.message ?? 'Connection failed'}');
      }
    } catch (e) {
      if (e is Exception) {
        rethrow;
      }
      throw Exception('Unexpected error: ${e.toString()}');
    }
  }

  Future<ResetPasswordResponse> resetPassword(ResetPasswordRequest request) async {
    try {
      final response = await _dio.post(
        '/auth/reset-password',
        data: request.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ResetPasswordResponse.fromJson(response.data);
      } else {
        throw Exception(response.data['message'] ?? 'Password reset failed');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        final errorMessage = e.response?.data is Map
            ? (e.response?.data['message'] ?? 'Password reset failed')
            : 'Password reset failed';
        throw Exception(errorMessage.toString());
      } else {
        throw Exception('Network error: ${e.message ?? 'Connection failed'}');
      }
    } catch (e) {
      if (e is Exception) {
        rethrow;
      }
      throw Exception('Unexpected error: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> getProfile() async {
    try {
      final response = await _dio.get('/profile');

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
      } else {
        throw Exception(response.data['message'] ?? 'Failed to get profile');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        final errorMessage = e.response?.data is Map
            ? (e.response?.data['message'] ?? 'Failed to get profile')
            : 'Failed to get profile';
        throw Exception(errorMessage.toString());
      } else {
        throw Exception('Network error: ${e.message ?? 'Connection failed'}');
      }
    } catch (e) {
      if (e is Exception) {
        rethrow;
      }
      throw Exception('Unexpected error: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> updateProfile({
    required String email,
    required int avaterId,
  }) async {
    try {
      final response = await _dio.put(
        '/profile',
        data: {
          'email': email,
          'avaterId': avaterId,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
      } else {
        throw Exception(response.data['message'] ?? 'Profile update failed');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        final errorMessage = e.response?.data is Map
            ? (e.response?.data['message'] ?? 'Profile update failed')
            : 'Profile update failed';
        throw Exception(errorMessage.toString());
      } else {
        throw Exception('Network error: ${e.message ?? 'Connection failed'}');
      }
    } catch (e) {
      if (e is Exception) {
        rethrow;
      }
      throw Exception('Unexpected error: ${e.toString()}');
    }
  }

  Future<void> deleteProfile() async {
    try {
      final response = await _dio.delete('/profile');

      if (response.statusCode != 200 && response.statusCode != 201 && response.statusCode != 204) {
        throw Exception(response.data['message'] ?? 'Failed to delete profile');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        final errorMessage = e.response?.data is Map
            ? (e.response?.data['message'] ?? 'Failed to delete profile')
            : 'Failed to delete profile';
        throw Exception(errorMessage.toString());
      } else {
        throw Exception('Network error: ${e.message ?? 'Connection failed'}');
      }
    } catch (e) {
      if (e is Exception) {
        rethrow;
      }
      throw Exception('Unexpected error: ${e.toString()}');
    }
  }
}

