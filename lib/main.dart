import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:movies_app/features/movies/data/datasources/movie_service.dart';
import 'package:movies_app/features/movies/data/datasources/favorites_service.dart';
import 'package:movies_app/features/auth/data/datasources/auth_service.dart';
import 'package:movies_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:movies_app/features/movies/presentation/viewmodels/favorites_viewmodel.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:movies_app/core/localization/localization_provider.dart';

import 'core/constants/app_routes.dart';
import 'core/constants/routes_manger.dart';
import 'core/providers/auth_provider.dart';
import 'features/movies/presentation/viewmodels/movie_viewmodel.dart';

void main() {
  runApp(const MoviesApp());
}

class MoviesApp extends StatelessWidget {
  const MoviesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<LocalizationProvider>(
          create: (_) => LocalizationProvider(),
        ),

        Provider<Dio>(create: (_) => Dio()),

        Provider<AuthService>(create: (context) => AuthService()),

        ChangeNotifierProvider(create: (_) => AuthProvider()),

        ChangeNotifierProvider(create: (_) => AuthViewModel()),

        Provider<MovieService>(
          create: (context) => MovieService(context.read<Dio>()),
        ),

        Provider<FavoritesService>(
          create: (context) => FavoritesService(context.read<AuthService>()),
        ),


        ChangeNotifierProvider(
          create: (context) =>
              MovieViewModel(movieService: context.read<MovieService>()),
        ),

        ChangeNotifierProvider(create: (_) => LocalizationProvider()),

        ChangeNotifierProvider(
          create: (context) =>
              FavoritesViewModel(context.read<FavoritesService>()),
        ),
      ],
      child: Consumer<LocalizationProvider>(
        builder: (context, localization, _) {
          return ScreenUtilInit(
            designSize: const Size(430, 932),
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              title: localization.t('app_title'),
              locale: localization.locale,
              supportedLocales: const [Locale('en'), Locale('ar')],
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              localeResolutionCallback: (locale, supportedLocales) {
                if (locale == null) return supportedLocales.first;
                for (final supportedLocale in supportedLocales) {
                  if (supportedLocale.languageCode == locale.languageCode) {
                    return supportedLocale;
                  }
                }
                return supportedLocales.first;
              },

              builder: (context, widget) {
                if (widget == null) return const SizedBox.shrink();
                return Directionality(
                  textDirection: localization.textDirection,
                  child: widget,
                );
              },

              theme: ThemeData(primarySwatch: Colors.blue),
              onGenerateRoute: RouteManager.router,
              initialRoute: AppRoutes.splashScreen,
            ),
          );
        },
      ),
    );
  }
}