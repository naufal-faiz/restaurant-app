import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:seru_food/provider/restaurant_search_provider.dart';

class RestaurantSearchWidget extends StatelessWidget {
  const RestaurantSearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: TextField(
        decoration: const InputDecoration(
          hintText: 'Cari restoran',
          prefixIcon: Icon(Ionicons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        onChanged: (value) {
          context.read<RestaurantSearchProvider>().query = value;
        },
      ),
    );
  }
}
