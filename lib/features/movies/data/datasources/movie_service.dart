import 'package:dio/dio.dart';
import 'package:movies_app/features/movies/data/models/movie_model.dart';

class MovieService {
  final Dio _dio;
  static const String baseUrl = 'https://yts.lt/api/v2';


  MovieService(this._dio);


  MovieService.defaultClient() : _dio = Dio();

  Future<MovieListResponse> getMovies({
    int? page,
    int? limit,
    String? queryTerm,
    String? genre,
    String? sortBy,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (page != null) queryParams['page'] = page;
      if (limit != null) queryParams['limit'] = limit;
      if (queryTerm != null && queryTerm.isNotEmpty) {
        queryParams['query_term'] = queryTerm;
      }
      if (genre != null && genre.isNotEmpty) {
        queryParams['genre'] = genre;
      }
      if (sortBy != null) queryParams['sort_by'] = sortBy;

      final response = await _dio.get(
        '$baseUrl/list_movies.json',
        queryParameters: queryParams,
      );

      return MovieListResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch movies: ${e.toString()}');
    }
  }

  Future<MovieDetailsResponse> getMovieDetails(int movieId) async {
    try {
      final response = await _dio.get(
        '$baseUrl/movie_details.json',
        queryParameters: {
          'movie_id': movieId,
          'with_images': true,
          'with_cast': true,
        },
      );

      return MovieDetailsResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch movie details: ${e.toString()}');
    }
  }
}
