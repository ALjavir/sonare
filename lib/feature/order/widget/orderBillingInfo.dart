import 'package:flutter/material.dart';
import 'package:sonare/style/font.dart';
import 'package:wx_divider/wx_divider.dart';

class Orderbillinginfo extends StatefulWidget {
  final String name;
  final int number;
  final String address;
  const Orderbillinginfo({
    super.key,
    required this.name,
    required this.number,
    required this.address,
  });

  @override
  State<Orderbillinginfo> createState() => _OrderbillinginfoState();
}

class _OrderbillinginfoState extends State<Orderbillinginfo> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: Column(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Billing Info ',
                style: Fontstyle.thumbnile(18, Colors.black54, FontWeight.bold),
              ),
              Expanded(
                child: WxDivider(
                  pattern: WxDivider.dashed,
                  thickness: 1,
                  color: Colors.black12,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      // TextSpan(
                      //   text: 'Name: ',
                      //   style: Fontstyle.dis2front(18, Colors.black45

                      //       // Colors.black45
                      //       ),
                      // ),
                      TextSpan(
                        text: widget.name,
                        style: Fontstyle.nameFront(18),
                      ),
                    ],
                  ),
                ),
                Text(
                  widget.address,
                  style: Fontstyle.dis2front(16, Colors.black45),
                ),
                Text(widget.number.toString(), style: Fontstyle.priceFront(20)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
