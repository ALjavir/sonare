import 'package:flutter/material.dart';
import 'package:sonare/theme/style/font.dart';

class SigninToHeader extends StatelessWidget {
  const SigninToHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: 'Good to see you again\n',
            style: Fontstyle.ssFront(26, 8.0),
          ),
          TextSpan(
            text: "Welcome back to the fun side.\n\n\n\n",
            style: Fontstyle.txtfieldFront(24, Colors.white),
          ),
        ],
      ),
    );
  }
}
