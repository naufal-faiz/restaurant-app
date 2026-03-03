import 'dart:io';
import 'package:flutter/widgets.dart';
import 'package:seru_food/data/api/api_service.dart';
import 'package:seru_food/static/restaurant_list_result_state.dart';

class RestaurantSearchProvider extends ChangeNotifier {
  final ApiService _apiService;
  RestaurantSearchProvider(this._apiService);

  String _query = '';
  RestaurantListResultState _resultState = RestaurantListLoadingState();

  RestaurantListResultState get resultState => _resultState;

  String get query => _query;

  set query(String query) {
    _query = query;
    notifyListeners();
    searchRestaurant();
  }

  Future<void> searchRestaurant() async {
    try {
      _resultState = RestaurantListLoadingState();
      notifyListeners();

      final result = await _apiService.searchRestaurant(_query);

      if (result.error) {
        _resultState = RestaurantListErrorState(
          "Pencarian restoran gagal dimuat",
        );
        notifyListeners();
      } else {
        _resultState = RestaurantListLoadedState(result.restaurants);
        notifyListeners();
      }
    } on SocketException {
      _resultState = RestaurantListErrorState(
        "Koneksi internet tidak tersedia",
      );
      notifyListeners();
    } on Exception {
      _resultState = RestaurantListErrorState(
        "Terjadi kesalahan saat mencari restoran",
      );
      notifyListeners();
    }
  }
}
