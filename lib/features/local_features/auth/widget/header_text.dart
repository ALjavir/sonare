import 'package:flutter/material.dart';
import 'package:sonare/theme/style/font.dart';
import 'package:sonare/theme/style/icon.dart';

class SigninToHeader extends StatelessWidget {
  const SigninToHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: '\nGood to see you again\n',
            style: Fontstyle.ssFront(26, 8.0),
          ),
          TextSpan(
            text: "Welcome back to the fun side\n",
            style: Fontstyle.txtfieldFront(24, Colors.white),
          ),
          WidgetSpan(
            child: Image.asset(
              IconStyle.brandIcon(),
              scale: 10,
              color: Colors.white,
            ),
          ),
          TextSpan(text: '\n\n\n\n\n'),
        ],
      ),
    );
  }
}
