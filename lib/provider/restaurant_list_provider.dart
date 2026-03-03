import 'dart:io';
import 'package:flutter/widgets.dart';
import 'package:seru_food/data/api/api_service.dart';
import 'package:seru_food/static/restaurant_list_result_state.dart';

class RestaurantListProvider extends ChangeNotifier {
  final ApiService _apiService;
  RestaurantListProvider(this._apiService);

  RestaurantListResultState _resultState = RestaurantListNoneState();

  RestaurantListResultState get resultState => _resultState;

  Future<void> fetchRestaurantList() async {
    try {
      _resultState = RestaurantListLoadingState();
      notifyListeners();

      final result = await _apiService.getRestaurantList();

      if (result.error) {
        _resultState = RestaurantListErrorState(result.message);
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
        "Terjadi kesalahan saat memuat data",
      );
      notifyListeners();
    }
  }
}
