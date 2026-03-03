import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seru_food/data/api/api_service.dart';
import 'package:seru_food/provider/index_nav_provider.dart';
import 'package:seru_food/provider/carousel_slide_provider.dart';
import 'package:seru_food/provider/local_database_provider.dart';
import 'package:seru_food/provider/local_notification_provider.dart';
import 'package:seru_food/provider/restaurant_detail_provider.dart';
import 'package:seru_food/provider/restaurant_list_provider.dart';
import 'package:seru_food/provider/restaurant_search_provider.dart';
import 'package:seru_food/provider/shared_preferences_provider.dart';
import 'package:seru_food/screen/main/main_screen.dart';
import 'package:seru_food/screen/restaurant/detail/detail_screen.dart';
import 'package:seru_food/screen/setting/setting_screen.dart';
import 'package:seru_food/service/local_database_service.dart';
import 'package:seru_food/service/local_notification_service.dart';
import 'package:seru_food/service/shared_preferences_service.dart';
import 'package:seru_food/utils/theme_state.dart';
import 'package:seru_food/static/navigation_route.dart';
import 'package:seru_food/style/theme/restaurant_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final notificationService = LocalNotificationService();
  await notificationService.configureLocalTimeZone();
  await notificationService.init();

  final prefs = await SharedPreferences.getInstance();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => IndexNavProvider()),
        Provider(create: (context) => ApiService()),
        ChangeNotifierProvider(
          create: (context) =>
              RestaurantListProvider(context.read<ApiService>()),
        ),
        ChangeNotifierProvider(
          create: (context) =>
              RestaurantDetailProvider(context.read<ApiService>()),
        ),
        ChangeNotifierProvider(
          create: (context) =>
              RestaurantSearchProvider(context.read<ApiService>()),
        ),
        Provider(create: (context) => LocalDatabaseService()),
        ChangeNotifierProvider(
          create: (context) =>
              LocalDatabaseProvider(context.read<LocalDatabaseService>()),
        ),
        Provider(create: (context) => notificationService),
        ChangeNotifierProvider(
          create: (context) => LocalNotificationProvider(
            flutterNotificationService: context
                .read<LocalNotificationService>(),
          ),
        ),
        ChangeNotifierProvider(create: (context) => CarouselSlideProvider()),
        Provider(create: (context) => SharedPreferencesService(prefs)),
        ChangeNotifierProvider(
          create: (context) => SharedPreferencesProvider(
            context.read<SharedPreferencesService>(),
          ),
        ),
      ],
      child: const SeruFood(),
    ),
  );
}

class SeruFood extends StatelessWidget {
  const SeruFood({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SharedPreferencesProvider>(
      builder: (context, provider, child) {
        ThemeMode themeMode;
        switch (provider.themeState) {
          case ThemeState.system:
            themeMode = ThemeMode.system;
            break;
          case ThemeState.light:
            themeMode = ThemeMode.light;
            break;
          case ThemeState.dark:
            themeMode = ThemeMode.dark;
            break;
        }

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Seru Food!",
          theme: RestaurantTheme.lightTheme,
          darkTheme: RestaurantTheme.darkTheme,
          themeMode: themeMode,
          initialRoute: NavigationRoute.mainRoute.name,
          routes: {
            NavigationRoute.mainRoute.name: (context) => const MainScreen(),
            NavigationRoute.settingRoute.name: (context) =>
                const SettingScreen(),
            NavigationRoute.detailRoute.name: (context) => DetailScreen(
              restaurantId:
                  ModalRoute.of(context)?.settings.arguments as String? ?? '',
            ),
          },
        );
      },
    );
  }
}
