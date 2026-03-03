import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:seru_food/provider/index_nav_provider.dart';

class MainBottomNavBar extends StatelessWidget {
  const MainBottomNavBar({super.key, required this.navProvider});

  final IndexNavProvider navProvider;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: navProvider.indexBottomNav,
      onTap: (index) {
        context.read<IndexNavProvider>().goToPage(index);
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Ionicons.home_outline),
          activeIcon: Icon(Ionicons.home),
          label: 'Beranda',
        ),
        BottomNavigationBarItem(
          icon: Icon(Ionicons.restaurant_outline),
          activeIcon: Icon(Ionicons.restaurant),
          label: 'Restoran',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_border),
          activeIcon: Icon(Icons.favorite),
          label: 'Favorit',
        ),
        BottomNavigationBarItem(
          icon: Icon(Ionicons.cog_outline),
          activeIcon: Icon(Ionicons.cog),
          label: 'Pengaturan',
        ),
      ],
    );
  }
}
