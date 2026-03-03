import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seru_food/provider/index_nav_provider.dart';
import 'package:seru_food/screen/favorite/favorite_screen.dart';
import 'package:seru_food/screen/home/home_screen.dart';
import 'package:seru_food/screen/restaurant/list/restaurant_screen.dart';
import 'package:seru_food/screen/setting/setting_screen.dart';

class MainScreenBody extends StatelessWidget {
  const MainScreenBody({super.key, required this.navProvider});

  final IndexNavProvider navProvider;

  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: navProvider.pageController,
      onPageChanged: (index) {
        context.read<IndexNavProvider>().indexBottomNav = index;
      },
      children: const [
        HomeScreen(),
        RestaurantScreen(),
        FavoriteScreen(),
        SettingScreen(),
      ],
    );
  }
}
