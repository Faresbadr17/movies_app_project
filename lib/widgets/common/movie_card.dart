import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_colors.dart';

class MovieCard extends StatelessWidget {
  final String imagePath;
  final String rating;
  final double width;
  final double height;
  final bool isNetworkImage;

  const MovieCard({
    super.key,
    required this.imagePath,
    required this.rating,
    required this.width,
    required this.height,
    this.isNetworkImage = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          isNetworkImage
              ? CachedNetworkImage(
                  imageUrl: imagePath,
                  width: width,
                  height: height,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: AppColors.gray,
                    child: const Center(
                      child: CircularProgressIndicator(color: AppColors.yellow),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: AppColors.gray,
                    child: const Icon(
                      Icons.movie,
                      color: AppColors.yellow,
                      size: 50,
                    ),
                  ),
                )
              : Image.asset(
                  imagePath,
                  width: width,
                  height: height,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: AppColors.gray,
                    child: const Icon(
                      Icons.movie,
                      color: AppColors.yellow,
                      size: 50,
                    ),
                  ),
                ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              width: 58,
              height: 28,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    rating,
                    style: GoogleFonts.roboto(
                      color: AppColors.white,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(width: 5),
                  const Icon(
                    Icons.star_rate_rounded,
                    color: AppColors.yellow,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
