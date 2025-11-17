import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:sonare/theme/style/font.dart';
import 'package:sonare/theme/style/icon.dart';

class CustomElevatedButton extends StatelessWidget {
  final Future<void> Function() onPressed;

  const CustomElevatedButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 10,
            sigmaY: 10,
            tileMode: TileMode.clamp,
          ),
          child: ElevatedButton.icon(
            onPressed: () async {
              await onPressed();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              foregroundColor: Colors.white,
              padding: EdgeInsets.all(10),
              fixedSize: Size(250, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
                side: BorderSide(width: 1, color: Colors.white),
              ),
            ),
            label: Text('Confirm', style: Fontstyle.ssFront(18, 2.0)),
            icon: Image.asset(
              IconStyle.rightIcon(),
              scale: 16,
              color: Colors.white,
            ),
            iconAlignment: IconAlignment.end,
          ),
        ),
      ),
    );
  }
}
