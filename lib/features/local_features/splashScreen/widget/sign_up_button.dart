import 'package:flutter/material.dart';
import 'package:sonare/theme/style/font.dart';
import 'package:sonare/theme/style/icon.dart';

class SignUpButton extends StatelessWidget {
  const SignUpButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {
        // Get.to(() => SingupPage());
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white10,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.red,
        padding: EdgeInsets.all(10),
        fixedSize: Size(250, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
          side: BorderSide(color: Colors.transparent),
        ),
      ),
      label: Text(
        'Sign Up',
        style: Fontstyle.ssFront(18, 2.0), // Your custom font style
      ),
      icon: Image.asset(IconStyle.rightIcon(), scale: 16, color: Colors.white),
      iconAlignment: IconAlignment.end,
    );
  }
}
