import 'package:flutter/material.dart';
import 'package:seru_food/provider/shared_preferences_provider.dart';
import 'package:seru_food/utils/theme_state.dart';

class ThemeSwitch extends StatelessWidget {
  const ThemeSwitch({
    super.key,
    required this.isSystemTheme,
    required this.provider,
  });

  final bool isSystemTheme;
  final SharedPreferencesProvider provider;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: const Text('Gunakan Pengaturan Sistem'),
      subtitle: const Text('Sesuaikan tema dengan sistem perangkat'),
      value: isSystemTheme,
      onChanged: (value) {
        if (value) {
          provider.themeState = ThemeState.system;
        } else {
          final platformBrightness = MediaQuery.platformBrightnessOf(context);
          provider.themeState = platformBrightness == Brightness.dark
              ? ThemeState.dark
              : ThemeState.light;
        }
      },
    );
  }
}
