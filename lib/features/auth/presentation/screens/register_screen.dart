
import 'package:flutter/material.dart';
import 'package:movies_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:movies_app/widgets/common/custom_button.dart';
import 'package:movies_app/widgets/common/custom_password_field.dart';
import 'package:movies_app/widgets/common/custom_text_field.dart';
import 'package:movies_app/widgets/common/language_flags.dart';
import 'package:movies_app/widgets/common/navigation_link.dart';
import 'package:movies_app/widgets/common/validators.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/icon_manager.dart';
import '../../../../core/constants/image_manager.dart';
import '../../../../core/localization/localization_provider.dart';
import '../../../../core/providers/auth_provider.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();

  int _selectedAvatarId = 1;
  final List<int> _availableAvatars = [1, 2, 3, 4, 5, 6, 7, 8, 9];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (_formKey.currentState!.validate()) {
      final authProvider = Provider.of<AuthViewModel>(context, listen: false);
      final localization = Provider.of<LocalizationProvider>(context, listen: false);

      final success = await authProvider.register(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
        confirmPassword: _confirmPasswordController.text,
        phone: _phoneController.text.trim(),
        avaterId: _selectedAvatarId,
      );

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(localization.t('registration_success')),
            backgroundColor: AppColors.green,
          ),
        );
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authProvider.errorMessage ?? localization.t('registration_failed')),
            backgroundColor: AppColors.red,
          ),
        );
      }
    }
  }

  String _getAvatarPath(int avatarId) {
    switch (avatarId) {
      case 1:
        return ImageManager.avatar1;
      case 2:
        return ImageManager.avatar2;
      case 3:
        return ImageManager.avatar3;
      case 4:
        return ImageManager.avatar4;
      case 5:
        return ImageManager.avatar5;
      case 6:
        return ImageManager.avatar6;
      case 7:
        return ImageManager.avatar7;
      case 8:
        return ImageManager.avatar8;
      case 9:
        return ImageManager.avatar9;
      default:
        return ImageManager.avatar1;
    }
  }

  Widget _buildAvatar(int avatarId, bool isSelected, String avatarLabel) {
    final size = isSelected ? 180.0 : 80.0;
    final borderWidth = isSelected ? 3.0 : 0.0;

    return SizedBox(
      width: size,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: borderWidth > 0
                  ? Border.all(color: AppColors.yellow, width: borderWidth)
                  : null,
            ),
            child: ClipOval(
              child: Image.asset(
                _getAvatarPath(avatarId),
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  debugPrint('Error loading avatar $avatarId: $error');
                  debugPrint('Path: ${_getAvatarPath(avatarId)}');
                  return Container(
                    width: size,
                    height: size,
                    color: Colors.grey.shade800,
                    child: const Icon(
                      Icons.person,
                      size: 60,
                      color: AppColors.white,
                    ),
                  );
                },
              ),
            ),
          ),
          if (isSelected) ...[
            const SizedBox(height: 8),
            Text(
              avatarLabel,
              style: const TextStyle(color: AppColors.white, fontSize: 14),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSelectableAvatar(int avatarId, bool isSelected, String avatarLabel) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedAvatarId = avatarId;
        });
      },
      child: _buildAvatar(avatarId, isSelected, avatarLabel),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localization = context.watch<LocalizationProvider>();

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: AppColors.yellow,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    Text(
                      localization.t('register_title'),
                      style: const TextStyle(
                        fontSize: 24,
                        color: AppColors.yellow,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(width: 8),
                      _buildSelectableAvatar(
                        _availableAvatars[(_availableAvatars.indexOf(
                          _selectedAvatarId,
                        ) -
                            1 +
                            _availableAvatars.length) %
                            _availableAvatars.length],
                        false,
                        localization.t('pick_avatar'),
                      ),
                      const SizedBox(width: 16),
                      _buildSelectableAvatar(
                        _selectedAvatarId,
                        true,
                        localization.t('pick_avatar'),
                      ),
                      const SizedBox(width: 16),
                      // Next avatar (smaller)
                      _buildSelectableAvatar(
                        _availableAvatars[(_availableAvatars.indexOf(
                          _selectedAvatarId,
                        ) +
                            1) %
                            _availableAvatars.length],
                        false,
                        localization.t('pick_avatar'),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                CustomTextField(
                  controller: _nameController,
                  hintText: localization.t('name'),
                  prefixIcon: Image.asset(
                    IconManager.nameIcon,
                    width: 24,
                    height: 24,
                    color: AppColors.white,
                  ),
                  keyboardType: TextInputType.name,
                  textCapitalization: TextCapitalization.words,
                  validator: Validators.name,
                ),
                const SizedBox(height: 20),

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
                const SizedBox(height: 20),

                CustomPasswordField(
                  controller: _passwordController,
                  hintText: localization.t('password'),
                  validator: Validators.password,
                ),
                const SizedBox(height: 20),

                CustomPasswordField(
                  controller: _confirmPasswordController,
                  hintText: localization.t('confirm_password'),
                  validator: (value) => Validators.confirmPassword(
                    value,
                    _passwordController.text,
                  ),
                ),
                const SizedBox(height: 20),

                CustomTextField(
                  controller: _phoneController,
                  hintText: localization.t('phone'),
                  prefixIcon: Image.asset(
                    IconManager.phoneNumberIcon,
                    color: AppColors.white,
                  ),
                  keyboardType: TextInputType.phone,
                  validator: Validators.phone,
                ),
                const SizedBox(height: 30),

                Consumer<AuthProvider>(
                  builder: (context, authProvider, child) {
                    return CustomButton(
                      text: localization.t('create_account'),
                      onPressed: _handleRegister,
                      isLoading: authProvider.isLoading,
                    );
                  },
                ),
                const SizedBox(height: 20),

                NavigationLink(
                  prefixText: localization.t('have_account'),
                  linkText: localization.t('login_title'),
                  onTap: () {
                    Navigator.pushReplacementNamed(context, AppRoutes.login);
                  },
                ),
                const SizedBox(height: 40),

                const Center(child: LanguageFlags()),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}