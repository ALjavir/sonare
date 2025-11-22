import 'package:flutter/material.dart';
import 'package:sonare/theme/style/font.dart';

class HeaderProductText extends StatefulWidget {
  final String productTitle;
  final String productSubTitle;
  const HeaderProductText({
    super.key,
    required this.productTitle,
    required this.productSubTitle,
  });

  @override
  State<HeaderProductText> createState() => _HeaderProductNameState();
}

class _HeaderProductNameState extends State<HeaderProductText> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            widget.productTitle,
            style: Fontstyle.thumbnile(34, Colors.white, FontWeight.bold),
          ),
          Text(
            widget.productSubTitle,
            style: Fontstyle.thumbnile(22, Colors.white70, FontWeight.bold),
          ),
          SizedBox(height: 80),
        ],
      ),
    );
  }
}
