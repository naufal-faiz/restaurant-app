import 'package:flutter/material.dart';

enum RestaurantColor {
  blue("blue", Color.fromRGBO(52, 101, 109, 1));

  const RestaurantColor(this.name, this.color);

  final String name;
  final Color color;
}
