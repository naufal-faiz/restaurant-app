import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seru_food/provider/favorite_icon_provider.dart';
import 'package:seru_food/provider/restaurant_detail_provider.dart';
import 'package:seru_food/screen/restaurant/detail/favorite_icon_widget.dart';
import 'package:seru_food/screen/main/empty_state_widget.dart';
import 'package:seru_food/static/restaurant_detail_result_state.dart';
import 'package:seru_food/screen/restaurant/detail/restaurant_detail_body.dart';

class DetailScreen extends StatefulWidget {
  final String restaurantId;
  const DetailScreen({super.key, required this.restaurantId});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<RestaurantDetailProvider>().fetchRestaurantDetail(
        widget.restaurantId,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Restoran'),
        centerTitle: true,
        actions: [
          ChangeNotifierProvider(
            create: (context) => FavoriteIconProvider(),
            child: Consumer<RestaurantDetailProvider>(
              builder: (context, value, child) {
                return switch (value.resultState) {
                  RestaurantDetailLoadedState(data: var restaurant) =>
                    FavoriteIconWidget(restaurant: restaurant),
                  _ => const SizedBox(),
                };
              },
            ),
          ),
        ],
      ),
      body: Consumer<RestaurantDetailProvider>(
        builder: (context, provider, child) {
          final state = provider.resultState;

          if (state is RestaurantDetailLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is RestaurantDetailErrorState) {
            return EmptyStateWidget(
              message: "Gagal Memuat Detail",
              text: state.message,
              icon: Icons.error_outline_rounded,
            );
          }

          if (state is RestaurantDetailLoadedState) {
            return RestaurantDetailBody(restaurant: state.data);
          }

          return const SizedBox();
        },
      ),
    );
  }
}
