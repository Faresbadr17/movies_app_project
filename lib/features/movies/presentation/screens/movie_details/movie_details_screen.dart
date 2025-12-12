import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies_app/features/movies/presentation/viewmodels/favorites_viewmodel.dart';
import 'package:movies_app/core/localization/localization_provider.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_routes.dart';
import '../../viewmodels/movie_viewmodel.dart';

class MovieDetailsView extends StatefulWidget {
  final int? movieId;

  const MovieDetailsView({super.key, this.movieId});

  @override
  State<MovieDetailsView> createState() => _MovieDetailsViewState();
}

class _MovieDetailsViewState extends State<MovieDetailsView> {
  @override
  void initState() {
    super.initState();
    if (widget.movieId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final movieViewModel = Provider.of<MovieViewModel>(
          context,
          listen: false,
        );
        movieViewModel.fetchMovieDetails(widget.movieId!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final localization = context.watch<LocalizationProvider>();

    return Scaffold(
      backgroundColor: AppColors.black,
      body: Consumer<MovieViewModel>(
        builder: (context, movieViewModel, child) {
          if (movieViewModel.isLoading &&
              movieViewModel.selectedMovie == null) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.yellow),
            );
          }

          if (movieViewModel.error != null &&
              movieViewModel.selectedMovie == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${localization.t('error_loading_movies')}: ${movieViewModel.error}',
                    style: GoogleFonts.roboto(color: AppColors.white),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      if (widget.movieId != null) {
                        movieViewModel.fetchMovieDetails(widget.movieId!);
                      }
                    },
                    child: Text(localization.t('retry')),
                  ),
                ],
              ),
            );
          }

          final movie = movieViewModel.selectedMovie;
          if (movie == null) {
            return Center(
              child: Text(
                localization.t('no_movies_found'),
                style: const TextStyle(color: AppColors.white),
              ),
            );
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                _buildPosterHeader(context, movie, localization),


                Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        movie.title,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: AppColors.white,
                          fontSize: 22.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8.h),

                      // Year
                      Text(
                        movie.year.toString(),
                        style: GoogleFonts.roboto(
                          color: AppColors.white.withOpacity(0.6),
                          fontSize: 16.sp,
                        ),
                      ),
                      SizedBox(height: 24.h),


                      SizedBox(
                        width: double.infinity,
                        height: 50.h,
                        child: ElevatedButton(
                          onPressed: () {

                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.red,
                            foregroundColor: AppColors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15.r),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            localization.t('watch'),
                            style: GoogleFonts.roboto(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 24.h),


                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildMetricChip(
                            svg: SvgPicture.asset(
                              "assets/svg/fav.svg",
                              width: 28.w,
                              height: 25.h,
                            ),
                            value: (movie.likeCount ?? 15).toString(),
                          ),
                          SizedBox(width: 16.w),
                          _buildMetricChip(
                            svg: SvgPicture.asset(
                              "assets/svg/time.svg",
                              width: 28.w,
                              height: 25.h,
                            ),
                            value: '${movie.runtime ?? 90}',
                          ),
                          SizedBox(width: 16.w),
                          _buildMetricChip(
                            svg: SvgPicture.asset(
                              "assets/svg/star.svg",
                              width: 28.w,
                              height: 25.h,
                            ),
                            value: movie.rating.toStringAsFixed(1),
                          ),
                        ],
                      ),

                      if (movie.screenshots.isNotEmpty) ...[
                        SizedBox(height: 32.h),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            localization.t('screenshots'),
                            style: GoogleFonts.roboto(
                              color: AppColors.white,
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        ...movie.screenshots.map((screenshot) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12.r),
                              child: CachedNetworkImage(
                                imageUrl: screenshot,
                                width: double.infinity,
                                height: 180.h,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  height: 180.h,
                                  color: AppColors.gray.withOpacity(0.3),
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.yellow,
                                      strokeWidth: 2,
                                    ),
                                  ),
                                ),
                                errorWidget: (context, url, error) => Container(
                                  height: 180.h,
                                  color: AppColors.gray.withOpacity(0.3),
                                  child: Icon(
                                    Icons.image,
                                    color: AppColors.yellow,
                                    size: 40.sp,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ],


                      SizedBox(height: 16.h),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          localization.t('similar'),
                          style: GoogleFonts.roboto(
                            color: AppColors.white,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      _SimilarMoviesSection(
                        currentMovieId: movie.id,
                        genre: movie.genres.isNotEmpty
                            ? movie.genres.first
                            : null,
                      ),


                      if (movie.descriptionFull != null &&
                          movie.descriptionFull!.isNotEmpty) ...[
                        SizedBox(height: 32.h),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            localization.t('summary'),
                            style: GoogleFonts.roboto(
                              color: AppColors.white,
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            color: AppColors.gray,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Text(
                            movie.descriptionFull!,
                            style: GoogleFonts.roboto(
                              color: AppColors.white.withOpacity(0.9),
                              fontSize: 16.sp,
                              height: 1.6,
                            ),
                            textAlign: TextAlign.justify,
                          ),
                        ),
                      ],


                      if (movie.cast != null && movie.cast!.isNotEmpty) ...[
                        SizedBox(height: 32.h),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            localization.t('cast'),
                            style: GoogleFonts.roboto(
                              color: AppColors.white,
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        ...movie.cast!.map((castMember) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: _buildCastCard(castMember, localization),
                          );
                        }).toList(),
                      ],

                      if (movie.genres.isNotEmpty) ...[
                        SizedBox(height: 32.h),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            localization.t('genres'),
                            style: GoogleFonts.roboto(
                              color: AppColors.white,
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Wrap(
                          alignment: WrapAlignment.start,
                          spacing: 10.w,
                          runSpacing: 10.h,
                          children: movie.genres.map((genre) {
                            return Container(
                              padding: REdgeInsets.symmetric(
                                horizontal: 40.w,
                                vertical: 15.h,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.gray,
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Text(
                                genre,
                                style: GoogleFonts.roboto(
                                  color: AppColors.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                      SizedBox(height: 32.h),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }


  Widget _buildPosterHeader(
      BuildContext context,
      movie,
      LocalizationProvider localization,
      ) {
    return Stack(
      children: [

        SizedBox(
          height: 500.h,
          width: double.infinity,
          child: CachedNetworkImage(
            imageUrl: movie.largeCoverImage,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              color: AppColors.gray.withOpacity(0.3),
              child: const Center(
                child: CircularProgressIndicator(color: AppColors.yellow),
              ),
            ),
            errorWidget: (context, url, error) => Container(
              color: AppColors.gray.withOpacity(0.3),
              child: Icon(Icons.movie, size: 100.sp, color: AppColors.yellow),
            ),
          ),
        ),


        Container(
          height: 500.h,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                AppColors.black.withOpacity(0.5),
                AppColors.black,
              ],
              stops: const [0.0, 0.7, 1.0],
            ),
          ),
        ),

        SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: Icon(
                    Icons.arrow_back_ios,
                    color: AppColors.white,
                    size: 24.sp,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
                Consumer<FavoritesViewModel>(
                  builder: (context, favoritesViewModel, child) {
                    final isFavorite = favoritesViewModel.isFavorite(
                      movie.id.toString(),
                    );
                    return IconButton(
                      icon: Icon(
                        isFavorite ? Icons.bookmark : Icons.bookmark_border,
                        color: AppColors.white,
                        size: 24.sp,
                      ),
                      onPressed: () async {
                        if (isFavorite) {
                          await favoritesViewModel.removeFavorite(
                            movie.id.toString(),
                          );
                        } else {
                          await favoritesViewModel.addFavorite(
                            movieId: movie.id.toString(),
                            name: movie.title,
                            rating: movie.rating,
                            imageURL: movie.mediumCoverImage,
                            year: movie.year.toString(),
                          );
                        }
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),

        Positioned(
          top: 300.h,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              width: 70.w,
              height: 70.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.yellow,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.yellow.withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                color: AppColors.black,
                size: 45.sp,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMetricChip({required SvgPicture svg, required String value}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 9.h),
      decoration: BoxDecoration(
        color: AppColors.gray,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          svg,
          SizedBox(width: 14.w),
          Text(
            value,
            style: GoogleFonts.roboto(
              color: AppColors.white,
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCastCard(castMember, LocalizationProvider localization) {
    return Container(
      width: 398.w,
      height: 92.h,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.gray,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: CachedNetworkImage(
              imageUrl: castMember.urlSmallImage ?? '',
              width: 60.w,
              height: 60.h,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                width: 60.w,
                height: 60.h,
                color: AppColors.gray.withOpacity(0.3),
                child: Icon(Icons.person, color: AppColors.yellow, size: 30.sp),
              ),
              errorWidget: (context, url, error) => Container(
                width: 60.w,
                height: 60.h,
                color: AppColors.gray.withOpacity(0.3),
                child: Icon(Icons.person, color: AppColors.yellow, size: 30.sp),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${localization.t('cast_name')} : ${castMember.name}',
                  style: GoogleFonts.roboto(
                    color: AppColors.white,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '${localization.t('character')} : ${castMember.characterName}',
                  style: GoogleFonts.roboto(
                    color: AppColors.white.withOpacity(0.7),
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SimilarMoviesSection extends StatefulWidget {
  final int currentMovieId;
  final String? genre;

  const _SimilarMoviesSection({required this.currentMovieId, this.genre});

  @override
  State<_SimilarMoviesSection> createState() => _SimilarMoviesSectionState();
}

class _SimilarMoviesSectionState extends State<_SimilarMoviesSection> {
  bool _hasFetched = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<MovieViewModel>(
      builder: (context, vm, child) {
        if (widget.genre != null && !_hasFetched && vm.movies.isEmpty) {
          _hasFetched = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            vm.fetchMovies(genre: widget.genre, limit: 20);
          });
        }

        final similarMovies = vm.movies
            .where((m) => m.id != widget.currentMovieId)
            .take(10)
            .toList();

        if (similarMovies.isEmpty) {
          return const SizedBox.shrink();
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12.h,
            crossAxisSpacing: 12.w,
            childAspectRatio: 0.7,
          ),
          itemCount: similarMovies.length >= 4 ? 4 : similarMovies.length,
          itemBuilder: (context, index) {
            final similarMovie = similarMovies[index];
            return GestureDetector(
              onTap: () {
                vm.clearSelectedMovie();
                Navigator.pushNamed(
                  context,
                  AppRoutes.movieDetails,
                  arguments: {'movieId': similarMovie.id},
                );
              },
              child: _buildSimilarMovieCard(similarMovie),
            );
          },
        );
      },
    );
  }

  Widget _buildSimilarMovieCard(movie) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: CachedNetworkImage(
            imageUrl: movie.mediumCoverImage,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              color: AppColors.gray.withOpacity(0.3),
              child: const Center(
                child: CircularProgressIndicator(
                  color: AppColors.yellow,
                  strokeWidth: 2,
                ),
              ),
            ),
            errorWidget: (context, url, error) => Container(
              color: AppColors.gray.withOpacity(0.3),
              child: Icon(Icons.movie, color: AppColors.yellow, size: 30.sp),
            ),
          ),
        ),
        Positioned(
          top: 6.h,
          left: 6.w,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.7),
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.star, color: AppColors.yellow, size: 12.sp),
                SizedBox(width: 4.w),
                Text(
                  movie.rating.toStringAsFixed(1),
                  style: GoogleFonts.roboto(
                    color: AppColors.white,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}