import 'package:flutter/material.dart';
import 'package:sonare/theme/style/font.dart';
import 'package:sonare/theme/style/icon.dart';

class HeaderText extends StatefulWidget {
  final String title;
  final String subtitle;
  const HeaderText({super.key, required this.title, required this.subtitle});

  @override
  State<HeaderText> createState() => _HeaderTextState();
}

class _HeaderTextState extends State<HeaderText> {
  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: '\n${widget.title}\n',
            style: Fontstyle.ssFront(26, 8.0),
          ),
          TextSpan(
            text: '${widget.subtitle}\n',
            style: Fontstyle.txtfieldFront(24, Colors.white),
          ),
          WidgetSpan(
            child: Image.asset(
              IconStyle.brandIcon(),
              scale: 10,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
