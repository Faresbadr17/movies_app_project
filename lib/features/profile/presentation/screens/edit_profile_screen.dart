import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies_app/widgets/common/custom_button.dart';
import 'package:movies_app/widgets/common/custom_text_field.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/icon_manager.dart';
import '../../../../core/constants/image_manager.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final _nameController = TextEditingController(text: 'John Safwat');
  final _phoneController = TextEditingController(text: '01200000000');
  int _selectedAvatarId = 3;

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

  void _pickAvatar() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.gray,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
      ),
      builder: (context) => _AvatarPickerBottomSheet(
        selectedAvatarId: _selectedAvatarId,
        onAvatarSelected: (avatarId) {
          setState(() {
            _selectedAvatarId = avatarId;
          });
          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        title: Text(
          "Pick Avatar",
          style: TextStyle(
            color: AppColors.yellow,
            fontSize: 18,
            fontWeight: FontWeight.w400,
          ),
        ),
        backgroundColor: AppColors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.yellow),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Column(
          children: [
            const SizedBox(height: 20),

            Center(
              child: GestureDetector(
                onTap: _pickAvatar,
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(
                      color: AppColors.grayProfile,
                      width: 0.5,
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    _getAvatarPath(_selectedAvatarId),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            CustomTextField(
              controller: _nameController,
              hintText: 'Name',
              prefixIcon: Image.asset(
                IconManager.personIcon,
                color: AppColors.white,
              ),
              keyboardType: TextInputType.name,
            ),

            const SizedBox(height: 20),

            CustomTextField(
              controller: _phoneController,
              hintText: 'Phone Number',
              prefixIcon: Image.asset(
                IconManager.phoneNumberIcon,
                color: AppColors.white,
              ),
              keyboardType: TextInputType.phone,
            ),

            const SizedBox(height: 10),

            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.forgotPassword);
                },
                child: Text(
                  'Reset Password',
                  style: GoogleFonts.roboto(
                    color: AppColors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 170),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, AppRoutes.register);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.red,
                  foregroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Delete Account',
                  style: GoogleFonts.roboto(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            CustomButton(text: 'Update Data', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}

class _AvatarPickerBottomSheet extends StatefulWidget {
  final int selectedAvatarId;
  final Function(int) onAvatarSelected;

  const _AvatarPickerBottomSheet({
    required this.selectedAvatarId,
    required this.onAvatarSelected,
  });

  @override
  State<_AvatarPickerBottomSheet> createState() =>
      _AvatarPickerBottomSheetState();
}

class _AvatarPickerBottomSheetState extends State<_AvatarPickerBottomSheet> {
  late int _selectedAvatarId;
  final List<int> _availableAvatars = [1, 2, 3, 4, 5, 6, 7, 8, 9];

  @override
  void initState() {
    super.initState();
    _selectedAvatarId = widget.selectedAvatarId;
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

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.75,
      ),
      padding: EdgeInsets.only(
        left: 30.0,
        right: 30.0,
        top: 15.0,
        bottom: MediaQuery.of(context).viewInsets.bottom + 12.0,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),

          Flexible(
            child: GridView.builder(
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 10,
                childAspectRatio: 1,
              ),
              itemCount: _availableAvatars.length,
              itemBuilder: (context, index) {
                final avatarId = _availableAvatars[index];
                final isSelected = _selectedAvatarId == avatarId;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedAvatarId = avatarId;
                    });
                    widget.onAvatarSelected(avatarId);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.yellow
                            : AppColors.yellow.withValues(alpha: 0.3),
                        width: isSelected ? 3 : 2,
                      ),

                      color: isSelected
                          ? AppColors.yellow.withOpacity(0.56)
                          : Colors.transparent,
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: Image.asset(
                      _getAvatarPath(avatarId),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
