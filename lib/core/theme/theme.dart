import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/core/theme/app_pallete.dart';

class LightAppTheme {
  static final lightThemeMode = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppPallete.placeholerColorLight,
    scaffoldBackgroundColor: AppPallete.bgLight,
    fontFamily: 'JakartaSans',
    textTheme: ThemeData.light().textTheme.apply(
          bodyColor: AppPallete.textLight,
          displayColor: AppPallete.textLight,
        ),
    buttonTheme: ButtonThemeData(
      buttonColor: AppPallete.whiteColor,
      textTheme: ButtonTextTheme.primary,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppPallete.bgLight,
      iconTheme: IconThemeData(color: AppPallete.blackColor),
      titleTextStyle: TextStyle(
        color: AppPallete.textLight,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: 'JakartaSans',
      ),
    ),
    drawerTheme: DrawerThemeData(
      backgroundColor: AppPallete.bgLight,
      scrimColor: Colors.transparent,
    ),
  );
}

class DarkAppTheme {
  static final darkThemeMode = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppPallete.placeholerColorDark,
    scaffoldBackgroundColor: AppPallete.bgDark,
    fontFamily: 'JakartaSans',
    textTheme: ThemeData.dark().textTheme.apply(
          bodyColor: AppPallete.textDark,
          displayColor: AppPallete.textDark,
        ),
    buttonTheme: ButtonThemeData(
      buttonColor: AppPallete.buttonColor,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppPallete.bgDark,
      iconTheme: IconThemeData(color: AppPallete.whiteColor),
      titleTextStyle: TextStyle(
        color: AppPallete.textDark,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: 'JakartaSans',
      ),
    ),
    drawerTheme: DrawerThemeData(
      backgroundColor: AppPallete.bgDark,
      scrimColor: Colors.transparent,
    ),
  );
}
