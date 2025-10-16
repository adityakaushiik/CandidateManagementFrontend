import 'package:flutter/foundation.dart';

class LoadingProvider extends ChangeNotifier {
  int _active = 0;

  bool get isLoading => _active > 0;

  void start() {
    _active++;
    notifyListeners();
  }

  void stop() {
    if (_active > 0) {
      _active--;
      notifyListeners();
    }
  }

  void reset() {
    _active = 0;
    notifyListeners();
  }
}
