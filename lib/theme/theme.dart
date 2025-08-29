import 'package:flutter/material.dart';

final whiteTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: Colors.white,
  dividerTheme: DividerThemeData(color: Colors.black),
  colorScheme: const ColorScheme.light(
    primary: Colors.green,
    secondary: Colors.blue,
    surface: Colors.white,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: Colors.white,
  ),
  appBarTheme: const AppBarTheme(
    elevation: 0,
    centerTitle: true,
    iconTheme: IconThemeData(color: Colors.black),
    backgroundColor: Colors.green,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 24,
      fontWeight: FontWeight.w700,
    ),
    surfaceTintColor: Colors.transparent,
  ),
  listTileTheme: const ListTileThemeData(
    iconColor: Colors.black,
    textColor: Colors.black,
    titleTextStyle: TextStyle(fontSize: 18),
  ),
  textTheme: TextTheme(
    bodyMedium: const TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.w500,
      fontSize: 20,
    ),
    labelSmall: TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.w700,
      fontSize: 14,
    ),
  ),
);
