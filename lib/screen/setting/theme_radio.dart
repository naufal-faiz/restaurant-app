import 'package:flutter/material.dart';
import 'package:seru_food/provider/shared_preferences_provider.dart';
import 'package:seru_food/utils/theme_state.dart';

class ThemeRadio extends StatelessWidget {
  const ThemeRadio({
    super.key,
    required this.title,
    required this.value,
    required this.provider,
    this.isDisabled = false,
  });

  final String title;
  final ThemeState value;
  final SharedPreferencesProvider provider;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    return RadioListTile<ThemeState>(
      title: Text(title),
      value: value,
      groupValue: provider.themeState,
      onChanged: (value) {
        if (value != null) provider.themeState = value;
      },
    );
  }
}
