class Movie {
  final int id;
  final String url;
  final String imdbCode;
  final String title;
  final String titleEnglish;
  final String titleLong;
  final String slug;
  final int year;
  final double rating;
  final int runtime;
  final List<String> genres;
  final String? summary;
  final String? descriptionFull;
  final String? synopsis;
  final String? ytTrailerCode;
  final String language;
  final String? mpaRating;
  final String backgroundImage;
  final String backgroundImageOriginal;
  final String smallCoverImage;
  final String mediumCoverImage;
  final String largeCoverImage;
  final String state;
  final List<Torrent> torrents;
  final String dateUploaded;
  final int dateUploadedUnix;
  final int? likeCount;
  final String? mediumScreenshotImage1;
  final String? mediumScreenshotImage2;
  final String? mediumScreenshotImage3;
  final String? largeScreenshotImage1;
  final String? largeScreenshotImage2;
  final String? largeScreenshotImage3;
  final List<CastMember>? cast;

  Movie({
    required this.id,
    required this.url,
    required this.imdbCode,
    required this.title,
    required this.titleEnglish,
    required this.titleLong,
    required this.slug,
    required this.year,
    required this.rating,
    required this.runtime,
    required this.genres,
    this.summary,
    this.descriptionFull,
    this.synopsis,
    this.ytTrailerCode,
    required this.language,
    this.mpaRating,
    required this.backgroundImage,
    required this.backgroundImageOriginal,
    required this.smallCoverImage,
    required this.mediumCoverImage,
    required this.largeCoverImage,
    required this.state,
    required this.torrents,
    required this.dateUploaded,
    required this.dateUploadedUnix,
    this.likeCount,
    this.mediumScreenshotImage1,
    this.mediumScreenshotImage2,
    this.mediumScreenshotImage3,
    this.largeScreenshotImage1,
    this.largeScreenshotImage2,
    this.largeScreenshotImage3,
    this.cast,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    final ratingValue = json['rating'];
    final rating = ratingValue is int
        ? ratingValue.toDouble()
        : (ratingValue is double ? ratingValue : 0.0);
    List<String> genresList = [];
    if (json['genres'] != null) {
      if (json['genres'] is List) {
        genresList = List<String>.from(json['genres']);
      }
    }

    List<Torrent> torrentsList = [];
    if (json['torrents'] != null && json['torrents'] is List) {
      torrentsList = (json['torrents'] as List)
          .map((t) => Torrent.fromJson(t))
          .toList();
    }

    return Movie(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      url: json['url'] ?? '',
      imdbCode: json['imdb_code'] ?? '',
      title: json['title'] ?? '',
      titleEnglish: json['title_english'] ?? '',
      titleLong: json['title_long'] ?? '',
      slug: json['slug'] ?? '',
      year: json['year'] is int ? json['year'] : int.tryParse(json['year'].toString()) ?? 0,
      rating: rating,
      runtime: json['runtime'] is int ? json['runtime'] : int.tryParse(json['runtime'].toString()) ?? 0,
      genres: genresList,
      summary: json['summary'],
      descriptionFull: json['description_full'],
      synopsis: json['synopsis'],
      ytTrailerCode: json['yt_trailer_code'],
      language: json['language'] ?? '',
      mpaRating: json['mpa_rating'],
      backgroundImage: json['background_image'] ?? '',
      backgroundImageOriginal: json['background_image_original'] ?? '',
      smallCoverImage: json['small_cover_image'] ?? '',
      mediumCoverImage: json['medium_cover_image'] ?? '',
      largeCoverImage: json['large_cover_image'] ?? '',
      state: json['state'] ?? '',
      torrents: torrentsList,
      dateUploaded: json['date_uploaded'] ?? '',
      dateUploadedUnix: json['date_uploaded_unix'] is int
          ? json['date_uploaded_unix']
          : int.tryParse(json['date_uploaded_unix'].toString()) ?? 0,
      likeCount: json['like_count'] is int
          ? json['like_count']
          : (json['like_count'] != null
              ? int.tryParse(json['like_count'].toString())
              : null),
      mediumScreenshotImage1: json['medium_screenshot_image1'],
      mediumScreenshotImage2: json['medium_screenshot_image2'],
      mediumScreenshotImage3: json['medium_screenshot_image3'],
      largeScreenshotImage1: json['large_screenshot_image1'],
      largeScreenshotImage2: json['large_screenshot_image2'],
      largeScreenshotImage3: json['large_screenshot_image3'],
      cast: json['cast'] != null && json['cast'] is List
          ? (json['cast'] as List).map((c) => CastMember.fromJson(c)).toList()
          : null,
    );
  }

  List<String> get screenshots {
    final List<String> screens = [];
    if (mediumScreenshotImage1 != null && mediumScreenshotImage1!.isNotEmpty) {
      screens.add(mediumScreenshotImage1!);
    }
    if (mediumScreenshotImage2 != null && mediumScreenshotImage2!.isNotEmpty) {
      screens.add(mediumScreenshotImage2!);
    }
    if (mediumScreenshotImage3 != null && mediumScreenshotImage3!.isNotEmpty) {
      screens.add(mediumScreenshotImage3!);
    }
    return screens;
  }
}

class Torrent {
  final String url;
  final String hash;
  final String quality;
  final String type;
  final String isRepack;
  final String videoCodec;
  final String bitDepth;
  final String audioChannels;
  final int seeds;
  final int peers;
  final String size;
  final int sizeBytes;
  final String dateUploaded;
  final int dateUploadedUnix;

  Torrent({
    required this.url,
    required this.hash,
    required this.quality,
    required this.type,
    required this.isRepack,
    required this.videoCodec,
    required this.bitDepth,
    required this.audioChannels,
    required this.seeds,
    required this.peers,
    required this.size,
    required this.sizeBytes,
    required this.dateUploaded,
    required this.dateUploadedUnix,
  });

  factory Torrent.fromJson(Map<String, dynamic> json) {
    return Torrent(
      url: json['url'] ?? '',
      hash: json['hash'] ?? '',
      quality: json['quality'] ?? '',
      type: json['type'] ?? '',
      isRepack: json['is_repack'] ?? '0',
      videoCodec: json['video_codec'] ?? '',
      bitDepth: json['bit_depth'] ?? '',
      audioChannels: json['audio_channels'] ?? '',
      seeds: json['seeds'] is int
          ? json['seeds']
          : int.tryParse(json['seeds'].toString()) ?? 0,
      peers: json['peers'] is int
          ? json['peers']
          : int.tryParse(json['peers'].toString()) ?? 0,
      size: json['size'] ?? '',
      sizeBytes: json['size_bytes'] is int
          ? json['size_bytes']
          : int.tryParse(json['size_bytes'].toString()) ?? 0,
      dateUploaded: json['date_uploaded'] ?? '',
      dateUploadedUnix: json['date_uploaded_unix'] is int
          ? json['date_uploaded_unix']
          : int.tryParse(json['date_uploaded_unix'].toString()) ?? 0,
    );
  }
}

class MovieListResponse {
  final String status;
  final String statusMessage;
  final MovieListData data;

  MovieListResponse({
    required this.status,
    required this.statusMessage,
    required this.data,
  });

  factory MovieListResponse.fromJson(Map<String, dynamic> json) {
    return MovieListResponse(
      status: json['status'] ?? '',
      statusMessage: json['status_message'] ?? '',
      data: MovieListData.fromJson(json['data'] ?? {}),
    );
  }
}

class MovieListData {
  final int movieCount;
  final int limit;
  final int pageNumber;
  final List<Movie> movies;

  MovieListData({
    required this.movieCount,
    required this.limit,
    required this.pageNumber,
    required this.movies,
  });

  factory MovieListData.fromJson(Map<String, dynamic> json) {
    List<Movie> moviesList = [];
    if (json['movies'] != null && json['movies'] is List) {
      moviesList = (json['movies'] as List)
          .map((m) => Movie.fromJson(m))
          .toList();
    }

    return MovieListData(
      movieCount: json['movie_count'] is int
          ? json['movie_count']
          : int.tryParse(json['movie_count'].toString()) ?? 0,
      limit: json['limit'] is int
          ? json['limit']
          : int.tryParse(json['limit'].toString()) ?? 0,
      pageNumber: json['page_number'] is int
          ? json['page_number']
          : int.tryParse(json['page_number'].toString()) ?? 0,
      movies: moviesList,
    );
  }
}

class MovieDetailsResponse {
  final String status;
  final String statusMessage;
  final MovieDetailsData data;

  MovieDetailsResponse({
    required this.status,
    required this.statusMessage,
    required this.data,
  });

  factory MovieDetailsResponse.fromJson(Map<String, dynamic> json) {
    return MovieDetailsResponse(
      status: json['status'] ?? '',
      statusMessage: json['status_message'] ?? '',
      data: MovieDetailsData.fromJson(json['data'] ?? {}),
    );
  }
}

class MovieDetailsData {
  final Movie movie;

  MovieDetailsData({
    required this.movie,
  });

  factory MovieDetailsData.fromJson(Map<String, dynamic> json) {
    return MovieDetailsData(
      movie: Movie.fromJson(json['movie'] ?? {}),
    );
  }
}

class CastMember {
  final String name;
  final String characterName;
  final String? urlSmallImage;
  final String? imdbCode;

  CastMember({
    required this.name,
    required this.characterName,
    this.urlSmallImage,
    this.imdbCode,
  });

  factory CastMember.fromJson(Map<String, dynamic> json) {
    return CastMember(
      name: json['name'] ?? '',
      characterName: json['character_name'] ?? '',
      urlSmallImage: json['url_small_image'],
      imdbCode: json['imdb_code'],
    );
  }
}

