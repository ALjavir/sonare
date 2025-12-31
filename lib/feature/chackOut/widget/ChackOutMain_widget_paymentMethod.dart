import 'package:flutter/material.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';
import 'package:wx_divider/wx_divider.dart';

class ChackoutmainWidgetPaymentmethod extends StatefulWidget {
  const ChackoutmainWidgetPaymentmethod({super.key});

  @override
  State<ChackoutmainWidgetPaymentmethod> createState() =>
      _ChackoutmainWidgetPaymentmethodState();
}

class _ChackoutmainWidgetPaymentmethodState
    extends State<ChackoutmainWidgetPaymentmethod> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: Column(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Pyment Methods ',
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
                TextButton.icon(
                  style: ButtonStyle(
                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        side: const BorderSide(
                          color: Color(0xffCA1212),
                          width: 1,
                          style: BorderStyle.solid,
                        ),
                      ),
                    ),
                  ),
                  onPressed: () {},
                  iconAlignment: IconAlignment.end,
                  icon: Image.asset(
                    IconStyle.rightIcon(),
                    color: Color.fromARGB(190, 0, 0, 255),
                    scale: 14,
                  ),
                  label: Text(
                    'Cash On Delivery (COD)',
                    style: Fontstyle.nameFront(22),
                  ),
                ),
                Text(
                  '*Est Delivery Time 2 to 3 Working Day',
                  style: Fontstyle.dis2front(14, Color(0xffCA1212)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
