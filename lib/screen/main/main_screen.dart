import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seru_food/provider/index_nav_provider.dart';
import 'package:seru_food/screen/main/main_bottom_nav_bar.dart';
import 'package:seru_food/screen/main/main_screen_body.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final navProvider = context.watch<IndexNavProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hai!', style: Theme.of(context).textTheme.headlineSmall),
            Text(
              'Mau mam dimana hari ini?',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
      body: MainScreenBody(navProvider: navProvider),
      bottomNavigationBar: MainBottomNavBar(navProvider: navProvider),
    );
  }
}
