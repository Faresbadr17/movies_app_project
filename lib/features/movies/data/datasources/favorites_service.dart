import 'package:dio/dio.dart';
import 'package:movies_app/features/movies/data/models/favorite_model.dart';
import 'package:movies_app/features/auth/data/datasources/auth_service.dart';

class FavoritesService {
  static const String baseUrl = 'https://route-movie-apis.vercel.app/';
  final AuthService _authService;

  FavoritesService(this._authService);

  Dio _getDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        headers: {
          'Content-Type': 'application/json',
        },
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );
    

    final token = _authService.token;
    if (token != null && token.isNotEmpty) {
      dio.options.headers['Authorization'] = 'Bearer $token';
    }
    
    return dio;
  }

  Future<AddFavoriteResponse> addFavorite(AddFavoriteRequest request) async {
    try {
      final dio = _getDio();
      final response = await dio.post(
        '/favorites/add',
        data: request.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return AddFavoriteResponse.fromJson(response.data);
      } else {
        throw Exception(response.data['message'] ?? 'Failed to add favorite');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        final errorMessage = e.response?.data is Map
            ? (e.response?.data['message'] ?? 'Failed to add favorite')
            : 'Failed to add favorite';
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

  Future<GetAllFavoritesResponse> getAllFavorites() async {
    try {
      final dio = _getDio();
      final response = await dio.get('/favorites/all');

      if (response.statusCode == 200) {
        return GetAllFavoritesResponse.fromJson(response.data);
      } else {
        throw Exception(response.data['message'] ?? 'Failed to fetch favorites');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        final errorMessage = e.response?.data is Map
            ? (e.response?.data['message'] ?? 'Failed to fetch favorites')
            : 'Failed to fetch favorites';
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

  Future<RemoveFavoriteResponse> removeFavorite(String movieId) async {
    try {
      final dio = _getDio();
      final response = await dio.delete('/favorites/remove/$movieId');

      if (response.statusCode == 200 || response.statusCode == 201) {
        return RemoveFavoriteResponse.fromJson(response.data);
      } else {
        throw Exception(response.data['message'] ?? 'Failed to remove favorite');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        final errorMessage = e.response?.data is Map
            ? (e.response?.data['message'] ?? 'Failed to remove favorite')
            : 'Failed to remove favorite';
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

