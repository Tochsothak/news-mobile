import 'package:flutter/material.dart';

class AppSpacing {
  double h = 24;
  double w = 24;

  static vertical({double h = 24}) {
    return SizedBox(height: h);
  }

  static horizontal({double w = 24}) {
    return SizedBox(width: w);
  }
}
