import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies_app/widgets/common/custom_button.dart';

import '../../core/constants/app_colors.dart';

class OnboardingCard extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback? onNext;
  final VoidCallback? onBack;
  final bool showBackButton;

  final TextStyle? titleStyle;
  final TextStyle? descriptionStyle;

  final String nextButtonText;
  final String backButtonText;

  const OnboardingCard({
    super.key,
    required this.title,
    required this.description,
    this.onNext,
    this.onBack,
    this.showBackButton = true,
    this.titleStyle,
    this.descriptionStyle,
    this.nextButtonText = 'Next',
    this.backButtonText = 'Back',
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: AppColors.black.withOpacity(0.9),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style:
                  titleStyle ??
                  GoogleFonts.roboto(
                    color: AppColors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                  ),
            ),
            const SizedBox(height: 12),
            Text(
              description,
              textAlign: TextAlign.center,
              style:
                  descriptionStyle ??
                  GoogleFonts.roboto(
                    color: AppColors.white.withOpacity(0.85),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 1.6,
                  ),
            ),
            const SizedBox(height: 28),

            CustomButton(text: nextButtonText, onPressed: onNext),

            if (showBackButton) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton(
                  onPressed: onBack,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.yellow, width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    backButtonText,
                    style: GoogleFonts.roboto(
                      color: AppColors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
