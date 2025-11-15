import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SonareTextStyle extends StatelessWidget {
  const SonareTextStyle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: SizedBox(
        width: double.infinity,
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            children: [
              TextSpan(
                text: 'S',
                style: GoogleFonts.rougeScript(
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 80,
                    shadows: [Shadow(blurRadius: 20, color: Colors.white)],
                  ),
                ),
              ),
              TextSpan(
                text: 'onaré',
                style: GoogleFonts.rougeScript(
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    shadows: [Shadow(blurRadius: 10, color: Colors.white)],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
