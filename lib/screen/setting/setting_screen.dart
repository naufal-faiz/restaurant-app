import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seru_food/provider/local_notification_provider.dart';
import 'package:seru_food/provider/shared_preferences_provider.dart';
import 'package:seru_food/screen/setting/notification_switch.dart';
import 'package:seru_food/screen/setting/theme_radio.dart';
import 'package:seru_food/screen/setting/theme_switch.dart';
import 'package:seru_food/utils/theme_state.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<SharedPreferencesProvider>(
        builder: (context, provider, child) {
          final isSystemTheme = provider.themeState == ThemeState.system;
          final notificationProvider = context
              .watch<LocalNotificationProvider>();
          final isPermissionDenied =
              notificationProvider.permissionGranted == false;

          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              Text('Notifikasi', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              NotificationSwitch(
                isPermissionDenied: isPermissionDenied,
                provider: provider,
              ),
              const Divider(),

              const SizedBox(height: 8),

              Text(
                'Tema Aplikasi',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              ThemeSwitch(isSystemTheme: isSystemTheme, provider: provider),
              const Divider(),

              ThemeRadio(
                title: 'Mode Terang',
                provider: provider,
                value: ThemeState.light,
                isDisabled: isSystemTheme,
              ),

              ThemeRadio(
                title: 'Mode Gelap',
                provider: provider,
                value: ThemeState.dark,
                isDisabled: isSystemTheme,
              ),
            ],
          );
        },
      ),
    );
  }
}
