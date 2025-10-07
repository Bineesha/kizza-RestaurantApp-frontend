import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  // brightness: Brightness.light,
  fontFamily: 'PlusJakartaSans',
  bottomSheetTheme: BottomSheetThemeData(backgroundColor: Colors.white),
  iconTheme: const IconThemeData(color: Colors.white70),
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
  useMaterial3: true,
);
ThemeData darkTheme = ThemeData(
  // brightness: Brightness.dark,
   fontFamily: 'PlusJakartaSans',
  bottomSheetTheme: BottomSheetThemeData(backgroundColor: Colors.blueGrey),
  iconTheme: const IconThemeData(color: Colors.black),
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
  useMaterial3: true,
  
);