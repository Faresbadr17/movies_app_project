import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:movies_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:movies_app/core/localization/localization_provider.dart';

import 'package:movies_app/widgets/common/custom_text_field.dart';
import 'package:movies_app/widgets/common/custom_password_field.dart';
import 'package:movies_app/widgets/common/custom_button.dart';
import 'package:movies_app/widgets/common/navigation_link.dart';
import 'package:movies_app/widgets/common/or_separator.dart';
import 'package:movies_app/widgets/common/language_flags.dart';
import 'package:movies_app/widgets/common/validators.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/icon_manager.dart';
import '../../../../core/constants/image_manager.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      final authViewModel = Provider.of<AuthViewModel>(context, listen: false);
      final success = await authViewModel.login(
        _emailController.text.trim(),
        _passwordController.text,
      );

      final localization = context.read<LocalizationProvider>();

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(localization.t('login_success')),
            backgroundColor: AppColors.green,
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.all(16.w),
          ),
        );
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              authViewModel.errorMessage ?? localization.t('login_failed'),
            ),
            backgroundColor: AppColors.red,
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.all(16.w),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final localization = context.watch<LocalizationProvider>();

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: 20.h),
              Image.asset(
                ImageManager.movieLogo,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.movie,
                    size: 80,
                    color: AppColors.yellow,
                  );
                },
              ),
              SizedBox(height: 20.h),

              CustomTextField(
                controller: _emailController,
                hintText: localization.t('email'),
                prefixIcon: Image.asset(
                  IconManager.messageIcon,
                  color: AppColors.white,
                ),
                keyboardType: TextInputType.emailAddress,
                validator: Validators.email,
              ),

              SizedBox(height: 20.h),

              CustomPasswordField(
                controller: _passwordController,
                hintText: localization.t('password'),
                validator: Validators.password,
              ),

              SizedBox(height: 8.h),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.forgotPassword);
                  },
                  child: Text(
                    localization.t('forget_password'),
                    style: TextStyle(color: AppColors.yellow, fontSize: 14.sp),
                  ),
                ),
              ),

              SizedBox(height: 24.h),

              Consumer<AuthViewModel>(
                builder: (context, authViewModel, child) {
                  return CustomButton(
                    text: localization.t('login_button'),
                    onPressed: _handleLogin,
                    isLoading: authViewModel.isLoading,
                  );
                },
              ),

              SizedBox(height: 24.h),

              NavigationLink(
                prefixText: localization.t('dont_have_account'),
                linkText: localization.t('create_one'),
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.register);
                },
              ),

              SizedBox(height: 30.h),

              const Directionality(
                textDirection: TextDirection.ltr,
                child: OrSeparator(),
              ),

              SizedBox(height: 30.h),

              SizedBox(
                width: double.infinity,
                height: 56.h,
                child: ElevatedButton(
                  onPressed: () {
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.yellow,
                    foregroundColor: AppColors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18.r),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        IconManager.googleIcon,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.g_mobiledata,
                            size: 24,
                            color: AppColors.black,
                          );
                        },
                      ),
                      SizedBox(width: 12.w),
                      Text(
                        localization.t('login_with_google'),
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 40.h),

              const Center(child: LanguageFlags()),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}
