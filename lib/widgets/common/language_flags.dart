import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:movies_app/core/localization/localization_provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/icon_manager.dart';

class LanguageFlags extends StatelessWidget {
  const LanguageFlags({super.key});

  @override
  Widget build(BuildContext context) {
    final localization = context.watch<LocalizationProvider>();
    final bool isEnglish = localization.locale.languageCode == 'ar';


    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        width: 110.w,
        height: 48.h,
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(color: AppColors.yellow, width: 2.w),
        ),
        child: Stack(
          children: [
            AnimatedAlign(
              duration: const Duration(milliseconds: 200),
              alignment: isEnglish
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: Container(
                width: 40.w,
                height: 40.w,
                decoration: const BoxDecoration(
                  border: Border(
                    left: BorderSide(color: AppColors.yellow, width: 43),
                    right: BorderSide(color: AppColors.yellow, width: 43),
                    top: BorderSide(color: AppColors.yellow, width: 43),
                    bottom: BorderSide(color: AppColors.yellow, width: 43),
                  ),
                  color: AppColors.yellow,
                  shape: BoxShape.circle,
                ),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Expanded(
                  child: _flag(
                    path: IconManager.usaIcon,
                    onTap: () {
                      context.read<LocalizationProvider>().setLanguageCode(
                        'en',
                      );
                    },
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _flag(
                    path: IconManager.egyptIcon,
                    onTap: () {
                      context.read<LocalizationProvider>().setLanguageCode(
                        'ar',
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _flag({required String path, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(2.w),
        child: Center(
          child: Container(
            width: 40.w,
            height: 40.w,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black,
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              path,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.blue,
                  child: const Icon(Icons.flag, color: Colors.white, size: 30),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
