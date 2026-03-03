import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seru_food/data/model/restaurant.dart';
import 'package:seru_food/provider/restaurant_list_provider.dart';
import 'package:seru_food/screen/home/carousel_card.dart';
import 'package:seru_food/screen/home/restaurant_recomendation_list.dart';
import 'package:seru_food/screen/main/empty_state_widget.dart';
import 'package:seru_food/screen/restaurant/list/restaurant_card.dart';
import 'package:seru_food/static/navigation_route.dart';
import 'package:seru_food/static/restaurant_list_result_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CarouselCard(),
              const SizedBox(height: 16),
              Consumer<RestaurantListProvider>(
                builder: (context, provider, child) {
                  return switch (provider.resultState) {
                    RestaurantListLoadingState() => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    RestaurantListErrorState(error: var error) =>
                      EmptyStateWidget(
                        message: "Memuat Gagal",
                        text: error,
                        icon: Icons.cloud_off_rounded,
                      ),
                    RestaurantListLoadedState(data: var restaurants) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Rekomendasi Restoran',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          height: 210,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: restaurants.take(8).length,
                            separatorBuilder: (context, index) =>
                                const SizedBox(width: 8),
                            itemBuilder: (context, index) {
                              final restaurant = restaurants[index];
                              return RestaurantRecomendationList(
                                restaurant: restaurant,
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    NavigationRoute.detailRoute.name,
                                    arguments: restaurant.id,
                                  );
                                },
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Restoran Populer',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Builder(
                          builder: (context) {
                            final sortedRestaurants = List<Restaurant>.from(
                              restaurants,
                            )..sort((a, b) => b.rating.compareTo(a.rating));
                            final popularRestaurants = sortedRestaurants
                                .take(6)
                                .toList();

                            return ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: popularRestaurants.length,
                              itemBuilder: (context, index) {
                                final restaurant = popularRestaurants[index];
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child: RestaurantCard(
                                    restaurant: restaurant,
                                    onTap: () {
                                      Navigator.pushNamed(
                                        context,
                                        NavigationRoute.detailRoute.name,
                                        arguments: restaurant.id,
                                      );
                                    },
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                    _ => const SizedBox(),
                  };
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
