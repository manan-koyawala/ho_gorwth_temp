import 'package:udemy_x_ho_growth/utilities/package_export.dart';

ThemeData lightTheme() {
  return ThemeData(
    textTheme: TextTheme(
      headlineMedium: TextStyle(fontFamily: 'header'),
      displayMedium: TextStyle(fontFamily: 'normal'),
    ),
    brightness: Brightness.light,
    colorScheme:
        ColorScheme.fromSwatch().copyWith(primary: CustomColors.primaryColor),
    // colorSchemeSeed: primaryColor,
    canvasColor: CustomColors.appWhite, // background color
    shadowColor: CustomColors.greyLight,
    hintColor:
        CustomColors.primaryColor, // theme text color, theme button color
    cardColor: CustomColors.appBlack, // black text color
    splashColor: Colors.black, // theme button text color
    focusColor: Colors.grey.shade600, // navogation, secondary text
    hoverColor: Colors
        .black, // used whenever in light theme thing will black but in dark theme it will theme color
    // highlightColor: primaryColor,
    splashFactory: NoSplash.splashFactory,
  );
}

ThemeData darkTheme() {
  return ThemeData(
    textTheme: TextTheme(
      headlineMedium: TextStyle(fontFamily: 'header'),
      displayMedium: TextStyle(fontFamily: 'normal'),
    ),
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSwatch(brightness: Brightness.dark)
        .copyWith(primary: CustomColors.primaryColor),
    canvasColor: CustomColors.appBlack, // background color
    shadowColor: CustomColors.greyDark,
    hintColor:
        CustomColors.primaryColor, // theme text color, theme button color
    cardColor: CustomColors.appWhite, // black text color
    splashColor: Colors.black, // theme button text color
    focusColor: Colors.white70, // navogation, secondary text
    hoverColor: CustomColors
        .primaryColor, // used whenever in light theme thing will black but in dark theme it will theme color
    // highlightColor: Colors.black,
    splashFactory: NoSplash.splashFactory,
  );
}
