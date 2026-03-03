import 'package:flutter/material.dart';
import 'package:seru_food/provider/restaurant_detail_provider.dart';
import 'package:seru_food/screen/restaurant/detail/restaurant_detail_body.dart';

class RestaurantReviewForm extends StatelessWidget {
  const RestaurantReviewForm({
    super.key,
    required TextEditingController nameController,
    required TextEditingController reviewController,
    required this.provider,
    required this.widget,
  }) : _nameController = nameController,
       _reviewController = reviewController;

  final TextEditingController _nameController;
  final TextEditingController _reviewController;
  final RestaurantDetailProvider provider;
  final RestaurantDetailBody widget;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _nameController,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            labelText: "Nama",
          ),
        ),

        const SizedBox(height: 8),

        TextField(
          controller: _reviewController,
          maxLines: 3,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            labelText: "Ulasan",
          ),
        ),

        const SizedBox(height: 8),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: provider.isSubmittingReview
                ? null
                : () async {
                    final name = _nameController.text.trim();
                    final review = _reviewController.text.trim();

                    if (name.isEmpty || review.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Nama dan ulasan wajib diisi"),
                        ),
                      );
                      return;
                    }

                    await provider.addReview(
                      restaurantId: widget.restaurant.id,
                      name: name,
                      review: review,
                    );

                    if (provider.reviewMessage.isNotEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(provider.reviewMessage)),
                      );
                    }

                    if (!provider.isSubmittingReview) {
                      _nameController.clear();
                      _reviewController.clear();
                    }
                  },
            child: provider.isSubmittingReview
                ? const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text("Kirim Ulasan"),
          ),
        ),
      ],
    );
  }
}
