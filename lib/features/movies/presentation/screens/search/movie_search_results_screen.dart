import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies_app/widgets/common/movie_card.dart';
import 'package:movies_app/widgets/common/custom_nav_bar.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_routes.dart';
import '../../viewmodels/movie_viewmodel.dart';

class MovieSearchResultsView extends StatefulWidget {
  final String searchQuery;

  const MovieSearchResultsView({
    super.key,
    required this.searchQuery,
  });

  @override
  State<MovieSearchResultsView> createState() => _MovieSearchResultsViewState();
}

class _MovieSearchResultsViewState extends State<MovieSearchResultsView> {
  int selectedIndex = 1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final movieViewModel = Provider.of<MovieViewModel>(context, listen: false);
      movieViewModel.fetchMovies(queryTerm: widget.searchQuery, limit: 50);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      extendBody: true,
      body: Column(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.gray,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  style: GoogleFonts.roboto(
                    color: AppColors.white,
                    fontSize: 16,
                  ),
                  decoration: InputDecoration(
                    hintText: widget.searchQuery,
                    hintStyle: GoogleFonts.roboto(
                      color: AppColors.white.withOpacity(0.5),
                      fontSize: 16,
                    ),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: AppColors.white,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                ),
              ),
            ),
          ),
          // Movie Grid
          Expanded(
            child: Consumer<MovieViewModel>(
              builder: (context, movieViewModel, child) {
                if (movieViewModel.isLoading && movieViewModel.movies.isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.yellow),
                  );
                }

                if (movieViewModel.error != null &&
                    movieViewModel.movies.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Error: ${movieViewModel.error}',
                          style: GoogleFonts.roboto(color: AppColors.white),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            movieViewModel.fetchMovies(
                              queryTerm: widget.searchQuery,
                              limit: 50,
                            );
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                final movies = movieViewModel.movies;

                if (movies.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'No movies found',
                          style: GoogleFonts.roboto(color: AppColors.white),
                        ),
                      ],
                    ),
                  );
                }

                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: GridView.builder(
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
          ),
        ],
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
