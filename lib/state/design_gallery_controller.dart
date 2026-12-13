import 'package:flutter/foundation.dart';

class DesignGalleryController extends ChangeNotifier {
  int _currentScreenIndex = 0;
  final Map<int, int> _selectedNavByScreen = {};
  final Set<int> _completedActions = {};

  int get currentScreenIndex => _currentScreenIndex;
  int selectedNavFor(int screenIndex) => _selectedNavByScreen[screenIndex] ?? 0;
  bool isActionDone(int screenIndex) => _completedActions.contains(screenIndex);

  void showScreen(int screenIndex) {
    if (_currentScreenIndex == screenIndex) return;
    _currentScreenIndex = screenIndex;
    notifyListeners();
  }

  void selectNav(int screenIndex, int navIndex) {
    if (selectedNavFor(screenIndex) == navIndex) return;
    _selectedNavByScreen[screenIndex] = navIndex;
    notifyListeners();
  }

  void toggleAction(int screenIndex) {
    if (!_completedActions.add(screenIndex))
      _completedActions.remove(screenIndex);
    notifyListeners();
  }
}
