import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seru_food/provider/local_notification_provider.dart';
import 'package:seru_food/provider/shared_preferences_provider.dart';

class NotificationSwitch extends StatelessWidget {
  const NotificationSwitch({
    super.key,
    required this.isPermissionDenied,
    required this.provider,
  });

  final bool isPermissionDenied;
  final SharedPreferencesProvider provider;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: const Text('Pengingat Makan Siang'),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Aktifkan pengingat makan siang setiap jam 11 pagi'),
          if (isPermissionDenied) ...[
            const SizedBox(height: 4),
            const Text(
              'Notifikasi tidak diizinkan',
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ],
        ],
      ),
      value: provider.isDailyNotificationEnabled && !isPermissionDenied,
      onChanged: isPermissionDenied
          ? null
          : (value) async {
              final success = await context
                  .read<LocalNotificationProvider>()
                  .toggleDailyNotification(value);

              if (success) {
                provider.isDailyNotificationEnabled = value;
              } else {
                provider.isDailyNotificationEnabled = false;
              }
            },
    );
  }
}
