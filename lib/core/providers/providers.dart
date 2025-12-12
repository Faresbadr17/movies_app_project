import 'package:provider/provider.dart';
import 'package:dio/dio.dart';

import 'package:movies_app/features/auth/data/datasources/auth_service.dart';
import 'package:movies_app/features/movies/data/datasources/favorites_service.dart';
import 'package:movies_app/features/movies/data/datasources/movie_service.dart';

import 'package:movies_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:movies_app/features/movies/presentation/viewmodels/favorites_viewmodel.dart';


import '../../features/movies/presentation/viewmodels/movie_viewmodel.dart';
import '../localization/localization_provider.dart';


class AppProviders {

  static List<ChangeNotifierProvider> getProviders() {
    return [

      ChangeNotifierProvider<LocalizationProvider>(
        create: (_) => LocalizationProvider(),
      ),


      ChangeNotifierProvider<AuthViewModel>(
        create: (_) {
          final authViewModel = AuthViewModel();
          authViewModel.initialize();
          return authViewModel;
        },
      ),


      ChangeNotifierProvider<MovieViewModel>(
        create: (_) {
          final dio = Dio();
          final movieService = MovieService(dio);
          return MovieViewModel(movieService: movieService);
        },
      ),
    ];
  }


  static ChangeNotifierProxyProvider<AuthViewModel, FavoritesViewModel>
  getFavoritesProvider() {
    return ChangeNotifierProxyProvider<AuthViewModel, FavoritesViewModel>(
      create: (_) {
        final authService = AuthService();
        final favoritesService = FavoritesService(authService);
        return FavoritesViewModel(favoritesService);
      },
      update: (_, authViewModel, previous) {
        final authService = AuthService();
        if (authViewModel.token != null) {
          authService.setAuthToken(authViewModel.token!);
        }
        final favoritesService = FavoritesService(authService);
        return FavoritesViewModel(favoritesService);
      },
    );
  }
}
