import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seru_food/provider/local_database_provider.dart';
import 'package:seru_food/screen/restaurant/list/restaurant_card.dart';
import 'package:seru_food/static/navigation_route.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  void initState() {
    Future.microtask(() {
      context.read<LocalDatabaseProvider>().loadAllRestaurant();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<LocalDatabaseProvider>(
        builder: (context, value, child) {
          final favoriteList = value.restaurantList ?? [];
          return switch (favoriteList.isNotEmpty) {
            true => ListView.builder(
              itemCount: favoriteList.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: RestaurantCard(
                    restaurant: favoriteList[index],
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        NavigationRoute.detailRoute.name,
                        arguments: favoriteList[index].id,
                      );
                    },
                  ),
                );
              },
            ),
            _ => const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Yahh... restoran favoritmu masih kosong'),
                  SizedBox(height: 16),
                  Text('Yuk, cari restoran favoritmu!'),
                ],
              ),
            ),
          };
        },
      ),
    );
  }
}
