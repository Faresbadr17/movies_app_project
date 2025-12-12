import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies_app/widgets/common/movie_card.dart';
import 'package:movies_app/widgets/common/custom_nav_bar.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/image_manager.dart';

class WatchListView extends StatefulWidget {
  const WatchListView({super.key});

  @override
  State<WatchListView> createState() => _WatchListViewState();
}

class _WatchListViewState extends State<WatchListView> {
  int selectedIndex = 0;
  int selectedTab = 0;


  final List<Map<String, dynamic>> _watchListMovies = [
    {
      'poster': ImageManager.onboardingOne,
      'title': 'Black Widow',
      'rating': '7.7',
    },
    {'poster': ImageManager.movie2, 'title': 'Hobbs & Shaw', 'rating': '7.7'},
    {'poster': ImageManager.onboardingThree, 'title': '1917', 'rating': '7.7'},
    {'poster': ImageManager.movie3, 'title': 'Avengers', 'rating': '7.7'},
    {
      'poster': ImageManager.movie2,
      'title': 'Avengers Endgame',
      'rating': '7.7',
    },
    {
      'poster': ImageManager.onboardingFour,
      'title': 'Black Widow',
      'rating': '7.7',
    },
    {'poster': ImageManager.movie3, 'title': 'Black Panther', 'rating': '7.7'},
    {
      'poster': ImageManager.movie2,
      'title': 'Doctor Strange Multiverse of Madness',
      'rating': '7.7',
    },
    {
      'poster': ImageManager.onboardingFive,
      'title': 'Doctor Who The Day of the Doctor',
      'rating': '7.7',
    },
    {'poster': ImageManager.movie3, 'title': 'Godzilla', 'rating': '7.7'},
    {'poster': ImageManager.movie2, 'title': 'Wednesday', 'rating': '7.7'},
    {
      'poster': ImageManager.onboardingTwo,
      'title': 'Predator',
      'rating': '7.7',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      extendBody: true,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: AppColors.white),
          onPressed: () {

          },
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildTab(
              icon: Icons.list,
              label: 'Watch List',
              isSelected: selectedTab == 0,
              onTap: () {
                setState(() {
                  selectedTab = 0;
                });
              },
            ),
            const SizedBox(width: 32),
            _buildTab(
              icon: Icons.folder,
              label: 'History',
              isSelected: selectedTab == 1,
              onTap: () {
                setState(() {
                  selectedTab = 1;
                });
              },
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.folder, color: AppColors.white),
            onPressed: () {

            },
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.6,
        ),
        itemCount: _watchListMovies.length,
        itemBuilder: (context, index) {
          final movie = _watchListMovies[index];
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.movieDetails,
                arguments: {
                  'title': movie['title'],
                  'year': '2022',
                  'poster': movie['poster'],
                  'rating': movie['rating'],
                  'likes': 15,
                  'duration': 90,
                },
              );
            },
            child: MovieCard(
              imagePath: movie['poster'],
              rating: movie['rating'],
              width: double.infinity,
              height: double.infinity,
            ),
          );
        },
      ),
      bottomNavigationBar: CustomNavBar(
        selectedIndex: selectedIndex,
        onItemTap: (index) {
          setState(() {
            selectedIndex = index;
          });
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
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? AppColors.yellow : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.yellow : AppColors.white,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.roboto(
                color: isSelected ? AppColors.yellow : AppColors.white,
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
