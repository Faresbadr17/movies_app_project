import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies_app/widgets/common/custom_text_field.dart';
import 'package:movies_app/widgets/common/custom_button.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/image_manager.dart';

class AvatarSelectionView extends StatefulWidget {
  final int? initialAvatarId;

  const AvatarSelectionView({super.key, this.initialAvatarId});

  @override
  State<AvatarSelectionView> createState() => _AvatarSelectionViewState();
}

class _AvatarSelectionViewState extends State<AvatarSelectionView> {
  final _nameController = TextEditingController(text: 'John Safwat');
  final _phoneController = TextEditingController(text: '01200000000');
  late int _selectedAvatarId;
  bool _hasChanges = false;

  final List<int> _availableAvatars = [1, 2, 3, 4, 5, 6, 7, 8, 9];

  @override
  void initState() {
    super.initState();
    _selectedAvatarId = widget.initialAvatarId ?? 2;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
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
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.yellow),
          onPressed: () {
            if (_hasChanges) {
              Navigator.pop(context, _selectedAvatarId);
            } else {
              Navigator.pop(context);
            }
          },
        ),
        title: Text(
          'Pick Avatar',
          style: GoogleFonts.roboto(
            color: AppColors.yellow,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),

            Center(
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.yellow, width: 3),
                ),
                child: ClipOval(
                  child: Image.asset(
                    _getAvatarPath(_selectedAvatarId),
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppColors.gray,
                        child: const Icon(
                          Icons.person,
                          color: AppColors.white,
                          size: 75,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),

            CustomTextField(
              controller: _nameController,
              hintText: 'Name',
              prefixIcon: const Icon(
                Icons.person_outline,
                color: AppColors.white,
              ),
              keyboardType: TextInputType.name,
            ),
            const SizedBox(height: 20),

            CustomTextField(
              controller: _phoneController,
              hintText: 'Phone Number',
              prefixIcon: const Icon(
                Icons.phone_outlined,
                color: AppColors.white,
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),

            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () {

                },
                child: Text(
                  'Reset Password',
                  style: GoogleFonts.roboto(
                    color: AppColors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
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
                      _hasChanges = true;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected
                            ? AppColors.yellow
                            : Colors.transparent,
                        width: 3,
                      ),
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        _getAvatarPath(avatarId),
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: AppColors.gray,
                            child: const Icon(
                              Icons.person,
                              color: AppColors.white,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 40),

            CustomButton(
              text: 'Update Avatar',
              onPressed: () {
                Navigator.pop(context, _selectedAvatarId);
              },
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
