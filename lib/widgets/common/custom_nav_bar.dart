import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_colors.dart';

class CustomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTap;

  const CustomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
      child: Container(
        height: 61,
        decoration: BoxDecoration(
          color: AppColors.gray,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children:  [

            IconButton(
            onPressed: () => onItemTap(0),
      icon: SvgPicture.asset(
        "assets/svg/home.svg",
        color: selectedIndex == 0 ? AppColors.yellow : AppColors.white,
        width: 24,
        height: 24,
      ),
    ),


    IconButton(
    onPressed: () => onItemTap(1),
    icon: SvgPicture.asset(
    "assets/svg/search.svg",
    color: selectedIndex == 1 ? AppColors.yellow : AppColors.white,
    width: 24,
    height: 24,
    ),
    ),

    IconButton(
    onPressed: () => onItemTap(2),
    icon: SvgPicture.asset(
    "assets/svg/explore.svg",
    color: selectedIndex == 2 ? AppColors.yellow : AppColors.white,
    width: 24,
    height: 24,
    ),
    ),


    IconButton(
    onPressed: () => onItemTap(3),
      icon: SvgPicture.asset(
        "assets/svg/Profile.svg",
        color: selectedIndex == 3 ? AppColors.yellow : AppColors.white,
        width: 28,
        height: 28,
      ),
    ),
    ],
        ),
      ),
    );
  }
}
