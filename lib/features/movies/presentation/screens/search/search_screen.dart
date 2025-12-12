import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies_app/widgets/common/custom_nav_bar.dart';
import 'package:movies_app/widgets/common/movie_card.dart';
import 'package:movies_app/core/localization/localization_provider.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_routes.dart';
import '../../viewmodels/movie_viewmodel.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  int selectedIndex = 1;
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      final query = _searchController.text.trim();
      final movieViewModel = Provider.of<MovieViewModel>(
        context,
        listen: false,
      );

      if (query.isNotEmpty) {
        movieViewModel.fetchMovies(queryTerm: query, limit: 50);
      } else {
        movieViewModel.clearMovies();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final localization = context.watch<LocalizationProvider>();

    return Scaffold(
      backgroundColor: AppColors.black,
      extendBody: true,
      body: Column(
        children: [
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: TextField(
                controller: _searchController,
                style: GoogleFonts.roboto(color: AppColors.white, fontSize: 16),
                textAlignVertical: TextAlignVertical.center,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.gray,
                  hintText: localization.t('search_title'),
                  hintStyle: GoogleFonts.roboto(
                    color: AppColors.white.withOpacity(0.5),
                    fontSize: 16,
                  ),
                  prefixIcon:  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: SvgPicture.asset(
                      "assets/svg/search.svg",
                      width: 25,
                      height: 25,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 0,
                  ),
                ),
              ),
            ),
          ),

          Expanded(
            child: Consumer<MovieViewModel>(
              builder: (context, movieViewModel, child) {
                final movies = movieViewModel.movies;


                if (_searchController.text.trim().isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search,
                          size: 80,
                          color: AppColors.white.withOpacity(0.3),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          localization.t('search_hint'),
                          style: GoogleFonts.roboto(
                            color: AppColors.white.withOpacity(0.5),
                            fontSize: 16,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                }


                if (movieViewModel.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.yellow),
                  );
                }


                if (movieViewModel.error != null) {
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
                            final query = _searchController.text.trim();
                            if (query.isNotEmpty) {
                              movieViewModel.fetchMovies(
                                queryTerm: query,
                                limit: 50,
                              );
                            }
                          },
                          child: Text(localization.t('retry')),
                        ),
                      ],
                    ),
                  );
                }


                if (movies.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.movie_filter_outlined,
                          size: 80,
                          color: AppColors.white.withOpacity(0.3),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          localization.t('no_movies_found'),
                          style: GoogleFonts.roboto(
                            color: AppColors.white,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  );
                }


                return GridView.builder(
                  padding: const EdgeInsets.fromLTRB(
                    16,
                    8,
                    16,
                    kBottomNavigationBarHeight + 16,
                  ),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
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