import 'package:flutter/material.dart';
import 'package:udemy_x_ho_growth/utilities/custom/custom_colors.dart';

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

String formatTime(int seconds) {
  int minutes = seconds ~/ 60;
  int remainingSeconds = seconds % 60;

  String minutesStr = minutes.toString().padLeft(2, '0');
  String secondsStr = remainingSeconds.toString().padLeft(2, '0');

  return '$minutesStr:$secondsStr';
}

String formatQuizTime(int seconds) {
  int minutes = seconds ~/ 60;
  int remainingSeconds = seconds % 60;

  if (remainingSeconds == 0) {
    return '$minutes'; // Only minutes if seconds are 0
  } else {
    return '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
  }
}

Color getLessonSelectedColor(bool isLightMode) {
  return isLightMode ? CustomColors.lessonSelected : CustomColors.greyDark;
}

String formatMarks(double marks) {
  return marks % 1 == 0 ? marks.toInt().toString() : marks.toStringAsFixed(1);
}

String formatProgress(double marks) {
  return marks % 1 == 0 ? marks.toInt().toString() : marks.toStringAsFixed(2);
}
