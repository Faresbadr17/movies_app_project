import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies_app/widgets/common/custom_nav_bar.dart';
import 'package:movies_app/widgets/common/movie_card.dart';
import 'package:movies_app/features/movies/presentation/screens/browse/browse_screen.dart';
import 'package:movies_app/features/movies/presentation/screens/search/search_screen.dart';
import 'package:movies_app/core/localization/localization_provider.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_routes.dart';
import '../../../../../core/constants/image_manager.dart';
import '../../../../profile/presentation/screens/profile_view.dart';
import '../../viewmodels/movie_viewmodel.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int selectedIndex = 0;
  int currentCarouselIndex = 0;
  final ScrollController _scrollController = ScrollController();

  final List<Widget> pages = [
    const SearchView(),
    const BrowseView(),
    const ProfileView(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final movieViewModel = Provider.of<MovieViewModel>(context, listen: false);
      movieViewModel.fetchMovies(limit: 20);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void onItemTap(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final localization = context.watch<LocalizationProvider>();

    if (selectedIndex != 0) {
      return Scaffold(
        extendBody: true,
        backgroundColor: AppColors.black,
        body: pages[selectedIndex - 1],
        bottomNavigationBar: CustomNavBar(
          selectedIndex: selectedIndex,
          onItemTap: onItemTap,
        ),
      );
    }

    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.black,
      body: Consumer<MovieViewModel>(
        builder: (context, movieViewModel, child) {
          if (movieViewModel.isLoading && movieViewModel.movies.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.yellow),
            );
          }

          if (movieViewModel.error != null && movieViewModel.movies.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${localization.t('error_loading_movies')}: ${movieViewModel.error}',
                    style: GoogleFonts.roboto(color: AppColors.white),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      movieViewModel.fetchMovies(limit: 20);
                    },
                    child: Text(localization.t('retry')),
                  ),
                ],
              ),
            );
          }

          final movies = movieViewModel.movies;
          final featuredMovies = movies.take(5).toList();
          final Set<String> allGenres = {};
          for (var movie in movies) {
            allGenres.addAll(movie.genres);
          }
          final List<String> genresList = allGenres.toList()..sort();

          return Scrollbar(
            controller: _scrollController,
            thumbVisibility: true,
            child: SingleChildScrollView(
              controller: _scrollController,
              padding: const EdgeInsets.only(bottom: 110),
              child: Column(
                children: [
                  Column(
                    children: [
                      Stack(
                        children: [
                          if (featuredMovies.isNotEmpty &&
                              currentCarouselIndex < featuredMovies.length)
                            Container(
                              width: double.infinity,
                              height: 590,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(
                                    featuredMovies[currentCarouselIndex]
                                        .backgroundImage,
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            )
                          else
                            Container(
                              width: double.infinity,
                              height: 590,
                              color: AppColors.gray,
                            ),
                          Container(
                            width: double.infinity,
                            height: 590,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(ImageManager.homeGradient),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(top: 7.0),
                            child: Align(
                              alignment: Alignment.center,
                              child: Image(
                                image: AssetImage(
                                  ImageManager.availableNow,
                                ),
                              ),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(top: 450),
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: Image(
                                image: AssetImage(ImageManager.watchNow),
                              ),
                            ),
                          ),
                          if (featuredMovies.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 100),
                              child: Align(
                                alignment: Alignment.center,
                                child: CarouselSlider.builder(
                                  itemCount: featuredMovies.length,
                                  itemBuilder: (context, index, realIndex) {
                                    final movie = featuredMovies[index];
                                    return GestureDetector(
                                      onTap: () {
                                        Navigator.pushNamed(
                                          context,
                                          AppRoutes.movieDetails,
                                          arguments: {'movieId': movie.id},
                                        );
                                      },
                                      child: MovieCard(
                                        imagePath: movie.mediumCoverImage,
                                        rating: movie.rating.toStringAsFixed(1),
                                        width: 234,
                                        height: 351,
                                        isNetworkImage: true,
                                      ),
                                    );
                                  },
                                  options: CarouselOptions(
                                    height: 350,
                                    enlargeCenterPage: true,
                                    autoPlay: true,
                                    autoPlayInterval: const Duration(seconds: 3),
                                    viewportFraction: 0.65,
                                    onPageChanged: (index, reason) {
                                      setState(() {
                                        currentCarouselIndex = index;
                                      });
                                    },
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                  ...genresList.map((genre) {
                    final genreMovies = movies.where((m) => m.genres.contains(genre)).take(25).toList();
                    if (genreMovies.isEmpty) return const SizedBox.shrink();

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                localization.translateGenre(genre),
                                style: GoogleFonts.roboto(
                                  color: AppColors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedIndex = 2;
                                  });
                                },
                                child: Text(
                                  localization.t('see_more'),
                                  style: GoogleFonts.roboto(
                                    color: AppColors.yellow,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 220,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemBuilder: (context, index) {
                              final movie = genreMovies[index];
                              return Padding(
                                padding: EdgeInsets.only(
                                  right: index < genreMovies.length - 1 ? 16 : 0,
                                ),
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      AppRoutes.movieDetails,
                                      arguments: {'movieId': movie.id},
                                    );
                                  },
                                  child: MovieCard(
                                    imagePath: movie.mediumCoverImage,
                                    rating: movie.rating.toStringAsFixed(1),
                                    width: 146,
                                    height: 220,
                                    isNetworkImage: true,
                                  ),
                                ),
                              );
                            },
                            itemCount: genreMovies.length,
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                  const SizedBox(height: 70),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: CustomNavBar(
        selectedIndex: selectedIndex,
        onItemTap: onItemTap,
      ),
    );
  }
}

