import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Themes {
  static Color lightThemeColor = const Color(0xFF73c1c5),
      white = Colors.white,
      lightButtonColor = const Color(0xff0e3056),
      black = const Color(0xFF3A3A3A),
      darkThemeColor = const Color(0xFF5c9a9e),
      darkButtonColor = const Color(0xFF244C64);

  // light theme
  static final lightTheme = ThemeData(
    fontFamily: 'Revolin',
    primaryColorLight: lightThemeColor,
    primaryColorDark: const Color(0xff0e3056),
    brightness: Brightness.light,
    scaffoldBackgroundColor: white,
    useMaterial3: true,
    primaryTextTheme: TextTheme(
        displayLarge: TextStyle(
            fontSize: 30,
            color: lightButtonColor,
            fontWeight: FontWeight.bold)),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        textStyle: const TextStyle(fontWeight: FontWeight.bold),
        foregroundColor: lightThemeColor,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
            foregroundColor: white,
            shape: const StadiumBorder(),
            backgroundColor: lightButtonColor)),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.white,
      titleTextStyle: const TextStyle(
        fontWeight: FontWeight.w500,
        color: Color(0xFF3A3A3A),
        fontSize: 23, //20
      ),
      iconTheme: IconThemeData(color: lightThemeColor),
      elevation: 0,
      actionsIconTheme: IconThemeData(color: lightThemeColor),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: white,
        statusBarIconBrightness: Brightness.dark,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      labelStyle: const TextStyle(
        color: Colors.grey,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.0),
        borderSide: BorderSide(color: Themes.lightThemeColor),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.0),
        borderSide: const BorderSide(color: Colors.red),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.0),
        borderSide: BorderSide(color: lightThemeColor),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.0),
        borderSide: BorderSide(color: lightThemeColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.0),
        borderSide: BorderSide(color: lightThemeColor),
      ),
    ),
    datePickerTheme: DatePickerThemeData(
        dayStyle: const TextStyle(
          color: Colors.white, // Change this to your desired color
        ),
        rangeSelectionBackgroundColor: lightThemeColor,
        headerBackgroundColor: lightThemeColor,
        backgroundColor: white),
  );

  // dark theme
  static final darkTheme = ThemeData(
    fontFamily: 'Revolin',
    primaryColorLight: const Color(0xFF5c9a9e),
    primaryColorDark: const Color(0xFF244C64),
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF3A3A3A),
    useMaterial3: true,
    primaryTextTheme: TextTheme(
        displayLarge: TextStyle(
            fontSize: 30, color: Themes.white, fontWeight: FontWeight.bold)),
    datePickerTheme: DatePickerThemeData(
        dayStyle: const TextStyle(
          color: Colors.white, // Change this to your desired color
        ),
        rangeSelectionBackgroundColor: darkThemeColor,
        headerBackgroundColor: darkThemeColor,
        backgroundColor: const Color(0xFF3A3A3A)),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        textStyle: const TextStyle(fontWeight: FontWeight.bold),
        foregroundColor: darkThemeColor,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      labelStyle:
          const TextStyle(color: Colors.grey, fontWeight: FontWeight.w700),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.0),
        borderSide: BorderSide(color: Themes.darkThemeColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: darkThemeColor),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
            foregroundColor: white,
            shape: const StadiumBorder(),
            backgroundColor: darkButtonColor)),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: const Color(0xFF3A3A3A),
      scrolledUnderElevation: 0,
      titleTextStyle: TextStyle(
        fontWeight: FontWeight.w500,
        color: white,
        fontSize: 23, //20
      ),
      iconTheme: const IconThemeData(color: Color(0xFF5c9a9e)),
      elevation: 0,
      actionsIconTheme: const IconThemeData(color: Color(0xFF5c9a9e)),
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Color(0xFF3A3A3A),
        statusBarIconBrightness: Brightness.light,
      ),
    ),
    //fontFamily: darkThemeFont,
    // switchTheme: SwitchThemeData(
    //   trackColor: MaterialStateProperty.resolveWith<Color>(
    //       (states) => const Color(0xFF5c9a9e)),
    // ),
  );

// colors
}
