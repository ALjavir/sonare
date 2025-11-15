import 'package:flutter/material.dart';
import 'package:sonare/theme/style/font.dart';
import 'package:sonare/theme/style/icon.dart';

class SignInButton extends StatelessWidget {
  const SignInButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {
        // Get.to(() => SigninPage());
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        padding: EdgeInsets.all(10),
        fixedSize: Size(250, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
          side: BorderSide(width: 1, color: Colors.white30),
        ),
      ),
      label: Text(
        'Sign In',
        style: Fontstyle.ssFront(18, 2.0), // Your custom font style
      ),
      icon: Image.asset(IconStyle.rightIcon(), scale: 16, color: Colors.white),
      iconAlignment: IconAlignment.end,
    );
  }
}
