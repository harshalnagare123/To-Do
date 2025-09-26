import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:get/get.dart';

const Color bluishClr = Color(0xFF4e5ae8);
const Color yellowClr = Color(0xFFFFB746);
const Color pinkClr = Color(0xFFff4667);
const Color white = Colors.white;
const primaryClr = bluishClr;
const Color darkGreyClr = Color(0xFF121212);


Color darkHeaderClr = Color(0xFF424242);
const Color themeClr = Color(0xFFEDFFED);


const Color tdRed = Color(0xFFDA4040);
const Color tdBlue = Color(0xFF5F52EE);

const Color tdBlack = Color(0xFF3A3A3A);
const Color tdGrey = Color(0xFF717171);

const Color tdBGColor = Color(0xFFEEEFF5);


class Themes {
  static final light = ThemeData(

      colorScheme: const ColorScheme.light(primary: Colors.white),
      // backgroundColor: Colors.white,
      primaryColor: primaryClr,
      brightness: Brightness.light);

  static final dark = ThemeData(

      appBarTheme: const AppBarTheme(
        color: darkGreyClr,
      ),
      // backgroundColor: darkGreyClr,
      primaryColor: darkGreyClr,
      brightness: Brightness.dark);
}

TextStyle get subHeadingStyle{
  return GoogleFonts.poppins (
    textStyle: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
        color:Get.isDarkMode?Colors.grey[400]:Colors.grey
    )
  );
}

TextStyle get headingStyle{
  return GoogleFonts.poppins (
      textStyle: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color:Get.isDarkMode?Colors.white:Colors.black
      )
  );
}

TextStyle get titleStyle{
  return GoogleFonts.poppins (
      textStyle: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color:Get.isDarkMode?Colors.white:Colors.black
      )
  );
}

TextStyle get subTitleStyle{
  return GoogleFonts.poppins (
      textStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color:Get.isDarkMode?Colors.grey[100]:Colors.grey[600]
      )
  );
}
