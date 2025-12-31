import 'package:flutter/material.dart';
import 'package:sonare/style/font.dart';

class ChackoutmainWidgetTop extends StatefulWidget {
  final String orderId;
  final String date;
  const ChackoutmainWidgetTop({
    super.key,
    required this.orderId,
    required this.date,
  });

  @override
  State<ChackoutmainWidgetTop> createState() => _ChackoutmainWidgetTopState();
}

class _ChackoutmainWidgetTopState extends State<ChackoutmainWidgetTop> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'Order: ',
                style: Fontstyle.disFront(
                  16,
                  // Colors.black45
                ),
              ),
              TextSpan(text: widget.orderId, style: Fontstyle.priceFront(18)),
            ],
          ),
        ),
        Text(
          widget.date,
          style: Fontstyle.disFront(
            16,
            // Colors.black45,
          ),
        ),
      ],
    );
  }
}
