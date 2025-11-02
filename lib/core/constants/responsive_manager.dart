// import 'package:flutter/material.dart';
//
// class ResponsiveManager {
//   static late double screenWidth;
//   static late double screenHeight;
//
//   static void init(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     screenWidth = size.width;
//     screenHeight = size.height;
//   }
//
//   static double width(double percent) => screenWidth * (percent / 100);
//   static double height(double percent) => screenHeight * (percent / 100);
//
//   static double defaultHorizontalPadding = ResponsiveManager.width(4.3);
//
//   static EdgeInsetsGeometry bottomNavButtonPadding =  EdgeInsets.fromLTRB(
//     defaultHorizontalPadding,
//     height(2),
//     defaultHorizontalPadding,
//     height(3.5),
//   );
// }
//
// addVerticalSpace(double height) {
//   return SizedBox(
//     height: ResponsiveManager.height(height),
//   );
// }
//
// addHorizontalSpace(double width) {
//   return SizedBox(
//     width: ResponsiveManager.width(width),
//   );
// }