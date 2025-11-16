import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:sonare/features/local_features/auth/page/sign_in_page/sign_in_page_main.dart';
import 'package:sonare/navigation/routes/routes_controller.dart';
import 'package:sonare/theme/style/font.dart';
import 'package:sonare/theme/style/icon.dart';

class SignInButton extends StatelessWidget {
  final RoutesController routesController;
  const SignInButton({super.key, required this.routesController});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 10,
          sigmaY: 10,
          tileMode: TileMode.clamp,
        ),
        child: ElevatedButton.icon(
          onPressed: () {
            routesController.signin(routesController);
            // Get.to(() => SignInPageMain(routesController: routesController));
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
            'Access Account  ',
            style: Fontstyle.ssFront(18, 2.0), // Your custom font style
          ),
          icon: Image.asset(
            IconStyle.rightIcon(),
            scale: 16,
            color: Colors.white,
          ),
          iconAlignment: IconAlignment.end,
        ),
      ),
    );
  }
}
