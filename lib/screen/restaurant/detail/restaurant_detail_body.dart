import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:readmore/readmore.dart';
import 'package:seru_food/data/api/restaurant_image_url.dart';
import 'package:seru_food/data/model/restaurant_detail.dart';
import 'package:seru_food/provider/restaurant_detail_provider.dart';
import 'package:seru_food/screen/restaurant/detail/detail_headline_widget.dart';
import 'package:seru_food/screen/restaurant/detail/detail_review_widget.dart';
import 'package:seru_food/screen/restaurant/detail/menu_horizontal_list.dart';
import 'package:seru_food/screen/restaurant/detail/restaurant_review_form.dart';

class RestaurantDetailBody extends StatefulWidget {
  final RestaurantDetail restaurant;
  const RestaurantDetailBody({super.key, required this.restaurant});

  @override
  State<RestaurantDetailBody> createState() => _RestaurantDetailBodyState();
}

class _RestaurantDetailBodyState extends State<RestaurantDetailBody> {
  final _nameController = TextEditingController();
  final _reviewController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RestaurantDetailProvider>();
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: widget.restaurant.pictureId,
              child: Image.network(
                RestaurantImageUrl.large(widget.restaurant.pictureId),
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 12),
            DetailHeadlineWidget(restaurant: widget.restaurant),

            const SizedBox(height: 16),
            Text("Deskripsi", style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 4),
            ReadMoreText(
              widget.restaurant.description,
              style: Theme.of(context).textTheme.bodyMedium,
              trimLines: 3,
              trimMode: TrimMode.Line,
              trimCollapsedText: "Lihat Selengkapnya",
              trimExpandedText: "Lihat Lebih Sedikit",
              colorClickableText: Theme.of(context).primaryColor,
            ),

            const SizedBox(height: 16),
            Text("Kategori", style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 4),
            Text(
              widget.restaurant.categories.map((e) => e.name).join(", "),
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            const SizedBox(height: 16),
            Text("Makanan", style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 4),
            MenuHorizontalList(
              items: widget.restaurant.menu.foods,
              imagePath: "assets/images/food.jpg",
            ),

            const SizedBox(height: 16),
            Text("Minuman", style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 4),
            MenuHorizontalList(
              items: widget.restaurant.menu.drinks,
              imagePath: "assets/images/drink.jpg",
            ),

            const SizedBox(height: 16),
            Center(
              child: Text(
                "Buat Ulasan",
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),

            const SizedBox(height: 16),

            RestaurantReviewForm(
              nameController: _nameController,
              reviewController: _reviewController,
              provider: provider,
              widget: widget,
            ),
            const SizedBox(height: 16),
            Text("Semua Ulasan", style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 4),
            DetailReviewWidget(restaurant: widget.restaurant),
          ],
        ),
      ),
    );
  }
}
