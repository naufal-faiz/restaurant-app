import 'package:flutter/widgets.dart';
import 'package:seru_food/service/local_notification_service.dart';

class LocalNotificationProvider extends ChangeNotifier {
  final LocalNotificationService flutterNotificationService;

  LocalNotificationProvider({required this.flutterNotificationService});

  bool? _permissionGranted;
  bool? get permissionGranted => _permissionGranted;

  Future<bool?> requestNotificationPermission() async {
    return await flutterNotificationService.requestPermission();
  }

  Future<bool> toggleDailyNotification(bool value) async {
    if (value) {
      final isGranted = await requestNotificationPermission();
      _permissionGranted = isGranted;
      notifyListeners();

      if (isGranted == true) {
        await flutterNotificationService.scheduleDailyElevenAMNotification(
          id: 1,
        );
        return true;
      } else {
        return false;
      }
    } else {
      await flutterNotificationService.cancelNotification(1);
      return true;
    }
  }
}
