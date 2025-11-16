import 'package:flutter/material.dart';
import 'package:sonare/theme/style/icon.dart';

class CustomBackbutton extends StatelessWidget {
  const CustomBackbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 70, 0, 10),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.white70,
              blurRadius: 8,
              spreadRadius: 1,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        child: IconButton(
          onPressed: () {},
          icon: Image.asset(IconStyle.backIcon(), scale: 18),
        ),
      ),
    );
  }
}
