import 'package:flutter/material.dart';

/// Shared navigation controller for the 5-tab adaptive shell.
class AppShellController extends ChangeNotifier {
  AppShellController._();

  static final AppShellController instance = AppShellController._();

  int _currentTabIndex = 0;
  int _examsFilterIndex = 0;

  int get currentTabIndex => _currentTabIndex;
  int get examsFilterIndex => _examsFilterIndex;

  void setTab(int index, {int? examsFilter}) {
    final nextTab = index.clamp(0, 4);
    final nextFilter = examsFilter?.clamp(0, 4) ?? _examsFilterIndex;
    if (_currentTabIndex == nextTab && _examsFilterIndex == nextFilter) {
      return;
    }
    _currentTabIndex = nextTab;
    _examsFilterIndex = nextFilter;
    notifyListeners();
  }

  void setExamsFilter(int filterIndex) {
    final nextFilter = filterIndex.clamp(0, 4);
    if (_examsFilterIndex == nextFilter) return;
    _examsFilterIndex = nextFilter;
    notifyListeners();
  }

  /// Pops pushed routes back to the shell root and switches to Home (tab 0).
  void goHome(BuildContext context) {
    Navigator.of(context).popUntil((route) => route.isFirst);
    setTab(0);
  }
}
