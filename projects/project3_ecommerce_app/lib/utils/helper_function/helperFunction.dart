import 'package:flutter/material.dart';

class KHelperFunction {
  KHelperFunction._();

  static double getDeviceWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double getDeviceHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }
}
