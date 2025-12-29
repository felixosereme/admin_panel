import 'package:flutter/widgets.dart';

class AppState extends ChangeNotifier{

  int _pageIndex = 0;
  bool _authenticated = false;
  bool _isBusy = false;

  bool get authenticated => _authenticated;
  bool get isBusy => _isBusy;
  int get pageIndex => _pageIndex;

  set setPageIndex(int index) {
    _pageIndex = index;
    notifyListeners();
  }

  set setAuthenticated(bool value) {
    _authenticated = value;
    notifyListeners();
  }

  set setBusy(bool value) {
    _isBusy = value;
    notifyListeners();
  }

}