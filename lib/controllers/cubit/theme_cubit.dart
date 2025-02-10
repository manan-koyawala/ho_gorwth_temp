import 'package:udemy_x_ho_growth/utilities/package_export.dart';

enum AppTheme { light, dark, system }

class ThemeCubit extends Cubit<AppTheme> {
  ThemeCubit() : super(AppTheme.system);

  void setSystemTheme() {
    emit(AppTheme.system);
  }

  void setLightTheme() {
    emit(AppTheme.light);
  }

  void setDarkTheme() {
    emit(AppTheme.dark);
  }
}

ThemeMode getThemeMode(AppTheme appTheme) {
  switch (appTheme) {
    case AppTheme.light:
      return ThemeMode.light;
    case AppTheme.dark:
      return ThemeMode.dark;
    case AppTheme.system:
      return ThemeMode.system;
  }
}
