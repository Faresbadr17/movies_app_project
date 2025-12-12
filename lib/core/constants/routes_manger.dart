import 'package:flutter/cupertino.dart';
import 'package:movies_app/features/profile/presentation/screens/profile_view.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/movies/presentation/screens/browse/browse_screen.dart';
import '../../features/movies/presentation/screens/home/home_screen.dart';
import '../../features/movies/presentation/screens/movie_details/movie_details_screen.dart';
import '../../features/movies/presentation/screens/search/movie_search_results_screen.dart';
import '../../features/movies/presentation/screens/search/search_screen.dart';
import '../../features/onboarding/presentation/screens/splash_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/profile/presentation/screens/watch_list_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/profile/presentation/screens/avatar_selection_screen.dart';
import '../../features/onboarding/presentation/screens/start_screen.dart';

import 'app_routes.dart';

class RouteManager {
  static Route? router(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.startScreen:
        return CupertinoPageRoute(builder: (context) => const StartScreen());

      case AppRoutes.splashScreen:
        return CupertinoPageRoute(builder: (context) => const SplashScreen());

      case AppRoutes.login:
        return CupertinoPageRoute(builder: (context) => const Login());

      case AppRoutes.register:
        return CupertinoPageRoute(builder: (context) => const Register());

      case AppRoutes.home:
        return CupertinoPageRoute(builder: (context) => const HomeView());

      case AppRoutes.search:
        return CupertinoPageRoute(builder: (context) => const SearchView());

      case AppRoutes.browse:
        return CupertinoPageRoute(builder: (context) => const BrowseView());

      case AppRoutes.profile:
        return CupertinoPageRoute(
          builder: (context) =>
          const ProfileView(),
        );

      case AppRoutes.editProfile:
        return CupertinoPageRoute(
          builder: (context) => const EditProfileView(),
        );

      case AppRoutes.avatarSelection:
        final initialAvatarId = settings.arguments as int?;
        return CupertinoPageRoute(
          builder: (context) =>
              AvatarSelectionView(initialAvatarId: initialAvatarId),
        );

      case AppRoutes.movieDetails:
        final args = settings.arguments as Map<String, dynamic>? ?? {};
        final movieId = args['movieId'] as int?;
        return CupertinoPageRoute(
          builder: (context) => MovieDetailsView(movieId: movieId),
        );

      case AppRoutes.forgotPassword:
        return CupertinoPageRoute(
          builder: (context) => const ForgotPasswordView(),
        );

      case AppRoutes.onboarding:
        final initialPage = settings.arguments as int? ?? 0;
        return CupertinoPageRoute(
          builder: (context) => OnboardingView(initialPage: initialPage),
        );

      case AppRoutes.watchList:
        return CupertinoPageRoute(builder: (context) => const WatchListView());

      case AppRoutes.movieSearchResults:
        final query = settings.arguments as String? ?? '';
        return CupertinoPageRoute(
          builder: (context) => MovieSearchResultsView(searchQuery: query),
        );

      case AppRoutes.startScreen:
        return CupertinoPageRoute(builder: (context) => const StartScreen());
    }

    return null;
  }
}

