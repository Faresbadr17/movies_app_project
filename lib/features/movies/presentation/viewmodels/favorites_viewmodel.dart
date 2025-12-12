import 'package:flutter/foundation.dart';
import 'package:movies_app/features/movies/data/models/favorite_model.dart';
import 'package:movies_app/features/movies/data/datasources/favorites_service.dart';

class FavoritesViewModel with ChangeNotifier {
  final FavoritesService _favoritesService;

  FavoritesViewModel(this._favoritesService);

  bool _isLoading = false;
  String? _errorMessage;
  List<FavoriteMovie> _favorites = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<FavoriteMovie> get favorites => _favorites;
  int get favoritesCount => _favorites.length;

  Future<bool> addFavorite({
    required String movieId,
    required String name,
    required double rating,
    required String imageURL,
    required String year,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final request = AddFavoriteRequest(
        movieId: movieId,
        name: name,
        rating: rating,
        imageURL: imageURL,
        year: year,
      );
      final response = await _favoritesService.addFavorite(request);

      if (response.data != null) {

        _favorites.add(response.data!);
        _isLoading = false;
        _errorMessage = null;
        notifyListeners();
        return true;
      } else {
        _isLoading = false;
        _errorMessage = 'Failed to add favorite';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> fetchAllFavorites() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _favoritesService.getAllFavorites();
      _favorites = response.data;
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

  Future<bool> removeFavorite(String movieId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _favoritesService.removeFavorite(movieId);

      _favorites.removeWhere((fav) => fav.movieId == movieId);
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

  bool isFavorite(String movieId) {
    return _favorites.any((fav) => fav.movieId == movieId);
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

