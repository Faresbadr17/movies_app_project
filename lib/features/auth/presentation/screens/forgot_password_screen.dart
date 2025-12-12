import 'package:flutter/material.dart';
import 'package:movies_app/widgets/common/custom_text_field.dart';
import 'package:movies_app/widgets/common/custom_button.dart';
import 'package:movies_app/core/localization/localization_provider.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/icon_manager.dart';
import '../../../../core/constants/image_manager.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localization = context.watch<LocalizationProvider>();

    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        title: Text(
          localization.t('forget_password'),
          style: const TextStyle(color: AppColors.yellow, fontSize: 16),
        ),
        backgroundColor: AppColors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.yellow),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            const SizedBox(height: 15),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.4,
              child: Image.asset(
                ImageManager.forgotPassword,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.lock_reset,
                    size: 200,
                    color: AppColors.yellow,
                  );
                },
              ),
            ),
            const SizedBox(height: 30),
            CustomTextField(
              controller: _emailController,
              hintText: localization.t('email'),
              prefixIcon: Image.asset(
                IconManager.messageIcon,
                color: AppColors.white,
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 22),
            CustomButton(
              text: localization.t('verify_email'),
              onPressed: () {
              },
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}