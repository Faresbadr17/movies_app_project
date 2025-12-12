import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies_app/widgets/common/movie_card.dart';
import 'package:movies_app/widgets/common/custom_nav_bar.dart';
import 'package:movies_app/core/localization/localization_provider.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_routes.dart';
import '../../viewmodels/movie_viewmodel.dart';

class BrowseView extends StatefulWidget {
  const BrowseView({super.key});

  @override
  State<BrowseView> createState() => _BrowseViewState();
}

class _BrowseViewState extends State<BrowseView> {
  int selectedIndex = 2;
  int selectedCategory = 0;

  final List<String> categories = [
    'All',
    'Action',
    'Animation',
    'Comedy',
    'Drama',
    'Horror',
    'Thriller',
    'Sci-Fi',
    'Romance',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final movieViewModel = Provider.of<MovieViewModel>(
        context,
        listen: false,
      );
      movieViewModel.fetchMovies(limit: 50);
    });
  }

  void _onCategoryChanged(int index) {
    setState(() {
      selectedCategory = index;
    });
    final movieViewModel = Provider.of<MovieViewModel>(context, listen: false);
    if (index == 0) {
      movieViewModel.fetchMovies(limit: 20);
    } else {
      movieViewModel.fetchMovies(genre: categories[index], limit: 50);
    }
  }

  @override
  Widget build(BuildContext context) {
    final localization = context.watch<LocalizationProvider>();

    return Scaffold(
      backgroundColor: AppColors.black,
      extendBody: true,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 110),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 80),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final isSelected = selectedCategory == index;
                    return Padding(
                      padding: const EdgeInsets.only(right: 12.0),
                      child: GestureDetector(
                        onTap: () => _onCategoryChanged(index),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.yellow
                                : Colors.transparent,
                            border: Border.all(
                              color: AppColors.yellow,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Center(
                            child: Text(
                              localization.translateGenre(categories[index]),
                              style: GoogleFonts.roboto(
                                color: isSelected
                                    ? AppColors.black
                                    : AppColors.yellow,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            // Movie Grid
            Consumer<MovieViewModel>(
              builder: (context, movieViewModel, child) {
                if (movieViewModel.isLoading && movieViewModel.movies.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.0),
                      child: CircularProgressIndicator(color: AppColors.yellow),
                    ),
                  );
                }

                if (movieViewModel.error != null &&
                    movieViewModel.movies.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        children: [
                          Text(
                            '${localization.t('error_loading_movies')}: ${movieViewModel.error}',
                            style: GoogleFonts.roboto(color: AppColors.white),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              if (selectedCategory == 0) {
                                movieViewModel.fetchMovies(limit: 50);
                              } else {
                                movieViewModel.fetchMovies(
                                  genre: categories[selectedCategory],
                                  limit: 50,
                                );
                              }
                            },
                            child: Text(localization.t('retry')),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final movies = movieViewModel.movies;

                if (movies.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Text(
                        localization.t('no_movies_found'),
                        style: GoogleFonts.roboto(color: AppColors.white),
                      ),
                    ),
                  );
                }

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.65,
                    ),
                    itemCount: movies.length,
                    itemBuilder: (context, index) {
                      final movie = movies[index];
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
                          width: double.infinity,
                          height: double.infinity,
                          isNetworkImage: true,
                        ),
                      );
                    },
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: CustomNavBar(
        selectedIndex: selectedIndex,
        onItemTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}

