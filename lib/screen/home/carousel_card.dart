import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seru_food/data/api/restaurant_image_url.dart';
import 'package:seru_food/provider/carousel_slide_provider.dart';
import 'package:seru_food/provider/restaurant_list_provider.dart';
import 'package:seru_food/static/restaurant_list_result_state.dart';

class CarouselCard extends StatefulWidget {
  const CarouselCard({super.key});

  @override
  State<CarouselCard> createState() => _CarouselCardState();
}

class _CarouselCardState extends State<CarouselCard> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final provider = context.read<RestaurantListProvider>();
      if (provider.resultState is RestaurantListNoneState) {
        provider.fetchRestaurantList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<RestaurantListProvider>(
      builder: (context, provider, child) {
        return switch (provider.resultState) {
          RestaurantListLoadingState() => const SizedBox(
            height: 200,
            child: Center(),
          ),
          RestaurantListErrorState() => SizedBox(
            height: 200,
            child: SizedBox(),
          ),
          RestaurantListLoadedState(data: var restaurants) => Builder(
            builder: (context) {
              final limitedRestaurants = restaurants.take(6).toList();
              return CarouselSlider.builder(
                itemCount: limitedRestaurants.length,
                itemBuilder: (context, index, realIndex) {
                  final restaurant = limitedRestaurants[index];
                  return Container(
                    width: MediaQuery.of(context).size.width,
                    margin: const EdgeInsets.symmetric(horizontal: 5.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: NetworkImage(
                          RestaurantImageUrl.large(restaurant.pictureId),
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.6),
                            Colors.transparent,
                          ],
                        ),
                      ),
                      padding: const EdgeInsets.all(16),
                      alignment: Alignment.bottomLeft,
                      child: Text(
                        restaurant.name,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
                options: CarouselOptions(
                  height: 200,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  aspectRatio: 16 / 9,
                  viewportFraction: 1,
                  autoPlayInterval: const Duration(seconds: 4),
                  autoPlayAnimationDuration: const Duration(milliseconds: 800),
                  autoPlayCurve: Curves.fastOutSlowIn,
                  onPageChanged: (index, reason) {
                    context.read<CarouselSlideProvider>().carouselIndex = index;
                  },
                ),
              );
            },
          ),
          _ => const SizedBox(height: 200),
        };
      },
    );
  }
}
