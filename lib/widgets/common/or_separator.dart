import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class OrSeparator extends StatelessWidget {
  const OrSeparator({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 80, right: 10),
            child: Divider(
              color: AppColors.yellow,
              thickness: 2,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Text(
            'OR',
            style: TextStyle(
              color: AppColors.yellow,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 10, right: 80),
            child: Divider(
              color: AppColors.yellow,
              thickness: 2,
            ),
          ),
        ),
      ],
    );
  }
}

