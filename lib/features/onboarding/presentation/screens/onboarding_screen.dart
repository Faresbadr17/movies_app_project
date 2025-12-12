import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:movies_app/core/localization/localization_provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/image_manager.dart';
import '../../../../widgets/common/onboarding_card.dart';

class OnboardingView extends StatefulWidget {
  final int initialPage;

  const OnboardingView({super.key, this.initialPage = 0});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _currentPage = widget.initialPage;
    _pageController = PageController(initialPage: widget.initialPage);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < 4) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final localization = Provider.of<LocalizationProvider>(context);

    final List<OnboardingPageData> pages = [
      OnboardingPageData(
        backgroundImage: ImageManager.onboardingOne,
        title: localization.t('onboarding_1_title'),
        description: localization.t('onboarding_1_desc'),
      ),
      OnboardingPageData(
        backgroundImage: ImageManager.onboardingTwo,
        title: localization.t('onboarding_2_title'),
        description: localization.t('onboarding_2_desc'),
      ),
      OnboardingPageData(
        backgroundImage: ImageManager.onboardingThree,
        title: localization.t('onboarding_3_title'),
        description: localization.t('onboarding_3_desc'),
      ),
      OnboardingPageData(
        backgroundImage: ImageManager.onboardingFour,
        title: localization.t('onboarding_4_title'),
        description: localization.t('onboarding_4_desc'),
      ),
      OnboardingPageData(
        backgroundImage: ImageManager.onboardingFive,
        title: localization.t('onboarding_5_title'),
        description: "",
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.black,
      body: PageView.builder(
        controller: _pageController,
        itemCount: pages.length,
        onPageChanged: (index) => setState(() => _currentPage = index),
        itemBuilder: (context, index) {
          final page = pages[index];

          return Stack(
            children: [
              Image.asset(
                page.backgroundImage,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),

              OnboardingCard(
                title: page.title,
                description: page.description ?? '',
                onNext: _nextPage,
                onBack: _previousPage,
                showBackButton: _currentPage > 0,

                nextButtonText: _currentPage == pages.length - 1
                    ? localization.t('onboarding_finish')
                    : localization.t('onboarding_next'),

                backButtonText: localization.t('onboarding_back'),
              ),
            ],
          );
        },
      ),
    );
  }
}

class OnboardingPageData {
  final String backgroundImage;
  final String title;
  final String? description;

  OnboardingPageData({
    required this.backgroundImage,
    required this.title,
    this.description,
  });
}
