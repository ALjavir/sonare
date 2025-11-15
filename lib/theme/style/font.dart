import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Fontstyle {
  static TextStyle appbarFont(double fontSize, Color color) {
    return GoogleFonts.dancingScript(
        textStyle: TextStyle(
            fontSize: fontSize, fontWeight: FontWeight.bold, color: color),
        decoration: TextDecoration.none);
  }

  static TextStyle brandnameFront(double fontSize) {
    return GoogleFonts.yrsa(
        textStyle: TextStyle(
            fontSize: fontSize,
            color: Colors.black45,
            fontWeight: FontWeight.w500),
        decoration: TextDecoration.none);
  }

  static TextStyle nameFront(
    double fontSize,
  ) {
    return GoogleFonts.merriweather(
        textStyle: TextStyle(
            fontSize: fontSize,
            //color: Color(0xff13467D)

            color: Color.fromARGB(190, 0, 0, 255),
            fontWeight: FontWeight.bold),
        decoration: TextDecoration.none);
  }

  static TextStyle priceFront(double fontSize) {
    return GoogleFonts.scopeOne(
        textStyle: TextStyle(
            fontSize: fontSize,
            // color: Color(0xff9F1B19),
            color: Color(0xffCA1212),
            //color: Colors.red),
            decoration: TextDecoration.none,
            fontWeight: FontWeight.bold));
  }

  static TextStyle disFront(
    double fontSize,
  ) {
    return GoogleFonts.lato(
        textStyle: TextStyle(
            fontSize: fontSize,
            color: Colors.black54,
            decoration: TextDecoration.none));
  }

  static TextStyle dis2front(double fontSize, Color color) {
    return GoogleFonts.lato(
        fontWeight: FontWeight.bold,
        textStyle: TextStyle(fontSize: fontSize, color: color),
        decoration: TextDecoration.none);
  }

  static TextStyle spcfront(double fontSize, Color color) {
    return GoogleFonts.lato(
        fontWeight: FontWeight.w500,
        textStyle: TextStyle(fontSize: fontSize, color: color),
        decoration: TextDecoration.none);
  }

  static TextStyle txtfieldFront(double fontSize, Color color) {
    return GoogleFonts.yrsa(
        textStyle: TextStyle(fontSize: fontSize, color: color),
        decoration: TextDecoration.none);
  }

  static TextStyle thumbnile(
      double fontSize, Color color, FontWeight fontweight) {
    return GoogleFonts.rosarivo(
        textStyle:
            TextStyle(fontSize: fontSize, color: color, fontWeight: fontweight),
        decoration: TextDecoration.none);
  }

  static TextStyle ssFront(double fontsize, glow) {
    return GoogleFonts.rosarivo(
      textStyle: TextStyle(
          fontSize: fontsize,
          fontWeight: FontWeight.w500,
          color: Color.fromARGB(255, 255, 255, 255),
          decoration: TextDecoration.none,
          shadows: [
            Shadow(
              blurRadius: glow,
              color: Colors.white,
            ),
          ]),
    );
  }
}
