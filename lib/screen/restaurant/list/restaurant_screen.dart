import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seru_food/provider/restaurant_list_provider.dart';
import 'package:seru_food/provider/restaurant_search_provider.dart';
import 'package:seru_food/screen/main/empty_state_widget.dart';
import 'package:seru_food/screen/restaurant/list/restaurant_card.dart';
import 'package:seru_food/screen/restaurant/list/restaurant_search_widget.dart';
import 'package:seru_food/static/navigation_route.dart';
import 'package:seru_food/static/restaurant_list_result_state.dart';

class RestaurantScreen extends StatefulWidget {
  const RestaurantScreen({super.key});

  @override
  State<RestaurantScreen> createState() => _RestaurantScreenState();
}

class _RestaurantScreenState extends State<RestaurantScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<RestaurantListProvider>().fetchRestaurantList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          RestaurantSearchWidget(),
          Expanded(
            child: Consumer<RestaurantListProvider>(
              builder: (context, restProvider, child) {
                return Consumer<RestaurantSearchProvider>(
                  builder: (context, searchProvider, child) {
                    final isSearching = searchProvider.query.isNotEmpty;
                    final state = isSearching
                        ? searchProvider.resultState
                        : restProvider.resultState;

                    return switch (state) {
                      RestaurantListLoadingState() => const Center(
                        child: CircularProgressIndicator(),
                      ),
                      RestaurantListLoadedState(data: var restaurantList) =>
                        restaurantList.isEmpty
                            ? const EmptyStateWidget(
                                message: "Restoran tidak ditemukan",
                                text:
                                    "Coba sesuaikan kata kunci pencarian Anda\nuntuk hasil yang lebih baik.",
                                icon: Icons.search_off_rounded,
                              )
                            : ListView.builder(
                                itemCount: restaurantList.length,
                                itemBuilder: (context, index) {
                                  final restaurant = restaurantList[index];
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 8,
                                    ),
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
                              ),
                      RestaurantListErrorState(error: var message) =>
                        EmptyStateWidget(
                          message: "Gagal Memuat",
                          text: message,
                          icon: Icons.error_outline_rounded,
                        ),
                      _ => const SizedBox(),
                    };
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
