import 'package:flutter/material.dart';
import 'colors.dart';

String fontFamily = 'HKGrotesk';

ThemeData lightTheme = ThemeData(
    fontFamily: fontFamily,
    scaffoldBackgroundColor: kWhite,
    useMaterial3: false,
    appBarTheme: AppBarTheme(
      iconTheme: IconThemeData(
        color: kPrimaryColor,
      ),
    ));

ThemeData darkTheme = ThemeData.dark(
  useMaterial3: false,
).copyWith(
  scaffoldBackgroundColor: kBlack,
);
