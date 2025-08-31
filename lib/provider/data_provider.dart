import 'package:flutter/cupertino.dart';

class DataProvider extends ChangeNotifier {
  int count = 0;

  ///for incrementing count
  void increment() {
    count++;
    notifyListeners();
  }

  /// for decrementing count
  void decrement() {
    count--;
    notifyListeners();
  }
}
