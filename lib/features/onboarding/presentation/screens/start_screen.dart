import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:movies_app/core/localization/localization_provider.dart';
import 'package:movies_app/widgets/common/custom_button.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/image_manager.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localization = Provider.of<LocalizationProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          Image.asset(
            ImageManager.startScreen,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),

          Padding(
            padding: const EdgeInsets.only(
              top: 430.0,
              left: 30,
              right: 33,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 100.h),


                Text(
                  localization.t('landing_title'),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 36.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.white,
                  ),
                ),

                SizedBox(height: 10.h),


                Text(
                  localization.t('landing_subtitle'),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                    color: AppColors.white.withOpacity(.5),
                  ),
                ),

                SizedBox(height: 24.h),


                CustomButton(
                  text: localization.t('explore_now'),
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                      context,
                      AppRoutes.onboarding,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
