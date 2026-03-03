import 'package:seru_food/data/model/category.dart';
import 'package:seru_food/data/model/menu.dart';
import 'package:seru_food/data/model/customer_review.dart';
import 'package:seru_food/data/model/restaurant.dart';

class RestaurantDetail {
  final String id;
  final String name;
  final String description;
  final String city;
  final String address;
  final String pictureId;
  final double rating;

  final List<Category> categories;
  final Menu menu;
  final List<CustomerReview> customerReviews;

  RestaurantDetail({
    required this.id,
    required this.name,
    required this.description,
    required this.city,
    required this.address,
    required this.pictureId,
    required this.rating,
    required this.categories,
    required this.menu,
    required this.customerReviews,
  });

  factory RestaurantDetail.fromJson(Map<String, dynamic> json) {
    return RestaurantDetail(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      city: json['city'],
      address: json['address'],
      pictureId: json['pictureId'],
      rating: (json['rating'] as num).toDouble(),
      categories: json['categories'] != null
          ? List<Category>.from(
              json['categories'].map((x) => Category.fromJson(x)),
            )
          : <Category>[],
      menu: Menu.fromJson(json['menus']),
      customerReviews: json['customerReviews'] != null
          ? List<CustomerReview>.from(
              json['customerReviews'].map((x) => CustomerReview.fromJson(x)),
            )
          : <CustomerReview>[],
    );
  }

  RestaurantDetail copyWith({
    String? id,
    String? name,
    String? description,
    String? city,
    String? address,
    String? pictureId,
    double? rating,
    List<Category>? categories,
    Menu? menu,
    List<CustomerReview>? customerReviews,
  }) {
    return RestaurantDetail(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      city: city ?? this.city,
      address: address ?? this.address,
      pictureId: pictureId ?? this.pictureId,
      rating: rating ?? this.rating,
      categories: categories ?? this.categories,
      menu: menu ?? this.menu,
      customerReviews: customerReviews ?? this.customerReviews,
    );
  }

  Restaurant toRestaurant() {
    return Restaurant(
      id: id,
      name: name,
      description: description,
      pictureId: pictureId,
      city: city,
      rating: rating,
    );
  }
}
