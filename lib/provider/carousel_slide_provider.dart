import 'package:flutter/material.dart';

class CarouselSlideProvider extends ChangeNotifier {
  int _carouselIndex = 0;

  int get carouselIndex => _carouselIndex;

  set carouselIndex(int index) {
    _carouselIndex = index;
    notifyListeners();
  }
}
