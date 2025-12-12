import 'package:flutter/foundation.dart';
import 'package:movies_app/features/movies/data/models/movie_model.dart';
import 'package:movies_app/features/movies/data/datasources/movie_service.dart';

class MovieViewModel extends ChangeNotifier {
  final MovieService _movieService;

  MovieViewModel({required MovieService movieService})
    : _movieService = movieService;

  List<Movie> _movies = [];
  Movie? _selectedMovie;
  bool _isLoading = false;
  String? _error;
  int _currentPage = 1;
  bool _hasMore = true;

  List<Movie> get movies => _movies;
  Movie? get selectedMovie => _selectedMovie;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get hasMore => _hasMore;

  Future<void> fetchMovies({
    int? page,
    int limit = 20,
    String? queryTerm,
    String? genre,
    String? sortBy,
    bool append = false,
  }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final response = await _movieService.getMovies(
        page: page ?? _currentPage,
        limit: limit,
        queryTerm: queryTerm,
        genre: genre,
        sortBy: sortBy,
      );

      if (append) {
        _movies.addAll(response.data.movies);
      } else {
        _movies = response.data.movies;
        _currentPage = 1;
      }

      _currentPage = response.data.pageNumber;
      _hasMore = _movies.length < response.data.movieCount;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchMovieDetails(int movieId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final response = await _movieService.getMovieDetails(movieId);
      _selectedMovie = response.data.movie;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearMovies() {
    _movies = [];
    _currentPage = 1;
    _hasMore = true;
    _error = null;
    notifyListeners();
  }

  void clearSelectedMovie() {
    _selectedMovie = null;
    notifyListeners();
  }
}
