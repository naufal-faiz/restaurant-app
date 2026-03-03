import 'package:flutter/widgets.dart';

class IndexNavProvider extends ChangeNotifier {
  int _indexBottomNav = 0;
  final PageController pageController = PageController(initialPage: 0);

  int get indexBottomNav => _indexBottomNav;

  set indexBottomNav(int value) {
    _indexBottomNav = value;
    notifyListeners();
  }

  void goToPage(int index) {
    _indexBottomNav = index;

    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    notifyListeners();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
