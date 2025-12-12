import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:movies_app/widgets/common/custom_button.dart';
import 'package:movies_app/widgets/common/custom_password_field.dart' show CustomPasswordField;
import 'package:movies_app/widgets/common/validators.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key});

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleChangePassword() async {
    if (_formKey.currentState!.validate()) {
      final authProvider = Provider.of<AuthViewModel>(context, listen: false);
      final success = await authProvider.resetPassword(
        _oldPasswordController.text,
        _newPasswordController.text,
      );

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Password changed successfully!'),
            backgroundColor: AppColors.green,
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.all(16.w),
          ),
        );
        Navigator.pop(context);
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authProvider.errorMessage ?? 'Password change failed'),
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
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Change Password',
          style: GoogleFonts.roboto(
            color: AppColors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40.h),

              CustomPasswordField(
                controller: _oldPasswordController,
                hintText: 'Old Password',
                validator: Validators.password,
              ),
              SizedBox(height: 20.h),

              CustomPasswordField(
                controller: _newPasswordController,
                hintText: 'New Password',
                validator: Validators.password,
              ),
              SizedBox(height: 20.h),

              CustomPasswordField(
                controller: _confirmPasswordController,
                hintText: 'Confirm New Password',
                validator: (value) => Validators.confirmPassword(
                  value,
                  _newPasswordController.text,
                ),
              ),
              SizedBox(height: 40.h),

              Consumer<AuthViewModel>(
                builder: (context, authProvider, child) {
                  return CustomButton(
                    text: 'Change Password',
                    onPressed: _handleChangePassword,
                    isLoading: authProvider.isLoading,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
