import 'dart:io';
import 'package:flutter/material.dart';
import 'package:seru_food/data/api/api_service.dart';
import 'package:seru_food/data/model/add_review_request.dart';
import 'package:seru_food/static/restaurant_detail_result_state.dart';

class RestaurantDetailProvider extends ChangeNotifier {
  final ApiService apiService;
  RestaurantDetailProvider(this.apiService);

  RestaurantDetailResultState _resultState = RestaurantDetailNoneState();
  RestaurantDetailResultState get resultState => _resultState;

  bool _isSubmittingReview = false;
  bool get isSubmittingReview => _isSubmittingReview;

  String _reviewMessage = '';
  String get reviewMessage => _reviewMessage;

  Future<void> addReview({
    required String restaurantId,
    required String name,
    required String review,
  }) async {
    try {
      _isSubmittingReview = true;
      notifyListeners();

      final result = await apiService.addReview(
        AddReviewRequest(id: restaurantId, name: name, review: review),
      );

      if (result.error) {
        _reviewMessage = result.message;
      } else {
        final currentState = _resultState;
        if (currentState is RestaurantDetailLoadedState) {
          final updatedRestaurant = currentState.data.copyWith(
            customerReviews: result.customerReviews,
          );
          _resultState = RestaurantDetailLoadedState(updatedRestaurant);
        }
        _reviewMessage = "Ulasan berhasil ditambahkan";
      }
      _isSubmittingReview = false;
      notifyListeners();
    } on SocketException {
      _isSubmittingReview = false;
      _reviewMessage = "Koneksi internet tidak tersedia";
      notifyListeners();
    } on Exception {
      _isSubmittingReview = false;
      _reviewMessage = "Terjadi kesalahan saat mengirim ulasan";
      notifyListeners();
    }
  }

  Future<void> fetchRestaurantDetail(String id) async {
    try {
      _resultState = RestaurantDetailLoadingState();
      notifyListeners();

      final result = await apiService.getRestaurantDetail(id);

      if (result.error) {
        _resultState = RestaurantDetailErrorState(result.message);
        notifyListeners();
      } else {
        _resultState = RestaurantDetailLoadedState(result.restaurant);
        notifyListeners();
      }
    } on SocketException {
      _resultState = RestaurantDetailErrorState(
        "Koneksi internet tidak tersedia",
      );
      notifyListeners();
    } on Exception {
      _resultState = RestaurantDetailErrorState(
        "Terjadi kesalahan saat memuat detail restoran",
      );
      notifyListeners();
    }
  }
}
