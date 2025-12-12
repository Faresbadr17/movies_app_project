import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies_app/core/localization/localization_provider.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/image_manager.dart';
import '../../../../widgets/common/custom_button.dart';
import '../../../../widgets/common/custom_nav_bar.dart';
import '../../../auth/presentation/viewmodels/auth_viewmodel.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  int selectedIndex = 3;
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final localization = context.watch<LocalizationProvider>();
    final authVM = Provider.of<AuthViewModel>(context);

    return Scaffold(
      backgroundColor: AppColors.grayProfile,
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 110.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                  vertical: 24.h,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 118.r,
                          height: 118.r,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              ImageManager.avatar3,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          authVM.currentUser?.name ?? "No Name Found",
                          style: GoogleFonts.roboto(
                            color: AppColors.white,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(width: 36.w),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(top: 20.h, left: 5.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  '12',
                                  style: GoogleFonts.roboto(
                                    color: AppColors.white,
                                    fontSize: 36.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 10.h),
                                Text(
                                  localization.t('watch_list'),
                                  style: GoogleFonts.roboto(
                                    color: AppColors.white,
                                    fontSize: 24.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),

                            SizedBox(width: 27.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  '10',
                                  style: GoogleFonts.roboto(
                                    color: AppColors.white,
                                    fontSize: 36.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 10.h),
                                Text(
                                  localization.t('history'),
                                  style: GoogleFonts.roboto(
                                    color: AppColors.white,
                                    fontSize: 24.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 2.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: CustomButton(
                        text: localization.t('edit_profile'),
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoutes.editProfile);
                        },
                        height: 52.h,
                      ),
                    ),

                    SizedBox(width: 16.w),
                    Expanded(
                      flex: 1,
                      child: SizedBox(
                        height: 52.h,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              AppRoutes.login,
                              (route) => false,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.red,
                            foregroundColor: AppColors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15.r),
                            ),
                            elevation: 0,
                          ),
                          child: Center(
                            child: Row(
                              children: [
                                Text(
                                  localization.t("exit"),
                                  style: GoogleFonts.roboto(
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                Icon(Icons.logout),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildTab(
                        icon: Icons.format_list_bulleted,
                        label: localization.t('watch_list'),
                        isSelected: selectedTab == 0,
                        onTap: () => setState(() => selectedTab = 0),
                      ),
                    ),
                    SizedBox(width: 30.w),
                    Expanded(
                      child: _buildTab(
                        icon: Icons.folder,
                        label: localization.t('history'),
                        isSelected: selectedTab == 1,
                        onTap: () => setState(() => selectedTab = 1),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 1.w, top: 4.h),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 3.h,
                        color: selectedTab == 0
                            ? AppColors.yellow
                            : Colors.transparent,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Container(
                        height: 3.h,
                        color: selectedTab == 1
                            ? AppColors.yellow
                            : Colors.transparent,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 2.h),
              Container(
                color: AppColors.black,
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.65,
                  child: Align(
                    alignment: const Alignment(0, -0.3),
                    child: Image.asset(
                      ImageManager.popcorn,
                      width: 130.r,
                      height: 130.r,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomNavBar(
        selectedIndex: selectedIndex,
        onItemTap: (index) {
          setState(() => selectedIndex = index);
        },
      ),
    );
  }

  Widget _buildTab({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(top: 8.h, bottom: 4.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.yellow, size: 30.sp),
            SizedBox(height: 8.h),
            Text(
              label,
              style: GoogleFonts.roboto(
                color: isSelected ? AppColors.yellow : AppColors.white,
                fontSize: 16.sp,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
