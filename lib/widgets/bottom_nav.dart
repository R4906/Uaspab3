import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;
  final int favoriteCount;
  final ValueChanged<int> onTap;

  const BottomNav({
    super.key,
    required this.currentIndex,
    required this.favoriteCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      backgroundColor: const Color(0xFF181818),
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.textMuted,
      selectedFontSize: 11,
      unselectedFontSize: 11,
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.search),
          label: 'Search',
        ),
        BottomNavigationBarItem(
          icon: Badge(
            isLabelVisible: favoriteCount > 0,
            label: Text('$favoriteCount'),
            backgroundColor: AppColors.primary,
            child: const Icon(Icons.favorite_border),
          ),
          activeIcon: Badge(
            isLabelVisible: favoriteCount > 0,
            label: Text('$favoriteCount'),
            backgroundColor: AppColors.primary,
            child: const Icon(Icons.favorite),
          ),
          label: 'Favorit',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Profil',
        ),
      ],
    );
  }
}
