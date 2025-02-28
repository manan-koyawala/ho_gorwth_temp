import 'package:flutter/material.dart';

String rupeeSymbol = "₹";

class Fonts {
  static String header = 'header'; // PlayfairDisplay-Regular
  static String normal = 'normal'; // Roboto-Regular
}

bool getThemeMode(BuildContext context) {
  return Theme.of(context).brightness == Brightness.light;
}

removeFocus() {
  FocusManager.instance.primaryFocus!.unfocus();
}
