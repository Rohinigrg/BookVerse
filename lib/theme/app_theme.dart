import 'package:book_verse/theme/app_color.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    fontFamily: 'Poppins',
    scaffoldBackgroundColor: AppColor.background,
    primaryColor: AppColor.primary,

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColor.background,
      foregroundColor: AppColor.primary,
      elevation: 0,
      centerTitle: true,
    ),
  );
}