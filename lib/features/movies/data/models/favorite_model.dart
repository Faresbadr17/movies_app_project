class FavoriteMovie {
  final String movieId;
  final String name;
  final double rating;
  final String imageURL;
  final String year;

  FavoriteMovie({
    required this.movieId,
    required this.name,
    required this.rating,
    required this.imageURL,
    required this.year,
  });

  factory FavoriteMovie.fromJson(Map<String, dynamic> json) {
    return FavoriteMovie(
      movieId: json['movieId']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      rating: json['rating'] is num 
          ? (json['rating'] as num).toDouble() 
          : (json['rating'] is String 
              ? double.tryParse(json['rating']) ?? 0.0 
              : 0.0),
      imageURL: json['imageURL']?.toString() ?? '',
      year: json['year']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'movieId': movieId,
      'name': name,
      'rating': rating,
      'imageURL': imageURL,
      'year': year,
    };
  }
}

class AddFavoriteRequest {
  final String movieId;
  final String name;
  final double rating;
  final String imageURL;
  final String year;

  AddFavoriteRequest({
    required this.movieId,
    required this.name,
    required this.rating,
    required this.imageURL,
    required this.year,
  });

  Map<String, dynamic> toJson() {
    return {
      'movieId': movieId,
      'name': name,
      'rating': rating,
      'imageURL': imageURL,
      'year': year,
    };
  }
}

class AddFavoriteResponse {
  final String message;
  final FavoriteMovie? data;

  AddFavoriteResponse({
    required this.message,
    this.data,
  });

  factory AddFavoriteResponse.fromJson(Map<String, dynamic> json) {
    FavoriteMovie? favoriteMovie;
    if (json['data'] != null) {
      try {
        if (json['data'] is Map<String, dynamic>) {
          favoriteMovie = FavoriteMovie.fromJson(json['data'] as Map<String, dynamic>);
        }
      } catch (e) {
        favoriteMovie = null;
      }
    }
    
    return AddFavoriteResponse(
      message: json['message']?.toString() ?? '',
      data: favoriteMovie,
    );
  }
}

class GetAllFavoritesResponse {
  final String message;
  final List<FavoriteMovie> data;

  GetAllFavoritesResponse({
    required this.message,
    required this.data,
  });

  factory GetAllFavoritesResponse.fromJson(Map<String, dynamic> json) {
    List<FavoriteMovie> favorites = [];
    if (json['data'] != null && json['data'] is List) {
      try {
        favorites = (json['data'] as List)
            .map((item) => FavoriteMovie.fromJson(item as Map<String, dynamic>))
            .toList();
      } catch (e) {
        favorites = [];
      }
    }
    
    return GetAllFavoritesResponse(
      message: json['message']?.toString() ?? '',
      data: favorites,
    );
  }
}

class RemoveFavoriteResponse {
  final String message;

  RemoveFavoriteResponse({
    required this.message,
  });

  factory RemoveFavoriteResponse.fromJson(Map<String, dynamic> json) {
    return RemoveFavoriteResponse(
      message: json['message']?.toString() ?? '',
    );
  }
}

