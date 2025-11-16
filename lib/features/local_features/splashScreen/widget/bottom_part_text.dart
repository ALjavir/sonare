import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sonare/theme/style/font.dart';

class BottomPartText extends StatelessWidget {
  const BottomPartText({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: "\n\nYour Ultimate Destination for Highend Audio\n",
            style: Fontstyle.txtfieldFront(18, Colors.white),
          ),
          TextSpan(
            text:
                "Discover, Compare, and Find Your Perfect Sound Companion\n\n",

            style: GoogleFonts.quicksand(
              textStyle: TextStyle(color: Colors.white, fontSize: 10),
            ),
          ),
        ],
      ),
    );
  }
}
