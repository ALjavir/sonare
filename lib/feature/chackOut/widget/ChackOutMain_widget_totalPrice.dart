import 'package:flutter/material.dart';
import 'package:sonare/style/font.dart';
import 'package:wx_divider/wx_divider.dart';

class ChackoutmainWidgetTotalprice extends StatefulWidget {
  final int fare;
  final String Division;
  final int tex;
  final double itemtotal;

  const ChackoutmainWidgetTotalprice({
    super.key,
    required this.fare,
    required this.Division,
    required this.itemtotal,
    required this.tex,
  });

  @override
  State<ChackoutmainWidgetTotalprice> createState() =>
      _ChackoutmainWidgetTotalpriceState();
}

class _ChackoutmainWidgetTotalpriceState
    extends State<ChackoutmainWidgetTotalprice> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(90, 2, 30, 2),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                flex: 1,
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(text: "Fare:", style: Fontstyle.nameFront(18)),
                    ],
                  ),
                ),
              ),
              Text(
                "${widget.fare.toString()}\$",
                style: Fontstyle.priceFront(22),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
          child: WxDivider(
            pattern: WxDivider.dashed,
            thickness: 1,
            color: Colors.black12,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(90, 2, 30, 2),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                flex: 1,
                child: Text("TEX:", style: Fontstyle.nameFront(18)),
              ),
              Text('${widget.tex}%', style: Fontstyle.priceFront(22)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
          child: WxDivider(
            direction: Axis.horizontal,
            pattern: WxDivider.dashed,
            color: const Color.fromARGB(122, 255, 0, 0),
            thickness: 1.0,
            lines: 1,
            spacing: 5.0,
            align: WxDividerAlign.center,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(90, 8, 30, 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                flex: 1,
                child: Text("Total:", style: Fontstyle.nameFront(18)),
              ),
              Text('${widget.itemtotal}\$', style: Fontstyle.priceFront(22)),
            ],
          ),
        ),
      ],
    );
  }
}
