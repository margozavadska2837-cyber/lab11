import 'package:flutter/material.dart';

class BorderRadiusProvider extends ChangeNotifier {
  double TL = 0;
  double TR = 0;
  double BL = 0;
  double BR = 0;

  void setTopLeft(double value) {
    TL = value;
    notifyListeners();
  }

  void setTopRight(double value) {
    TR = value;
    notifyListeners();
  }

  void setBottomLeft(double value) {
    BL = value;
    notifyListeners();
  }

  void setBottomRight(double value) {
    BR = value;
    notifyListeners();
  }
}