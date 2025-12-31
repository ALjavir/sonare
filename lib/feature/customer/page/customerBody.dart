import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/feature/customer/widget/customerInfo.dart';
import 'package:sonare/global/model/customerModel.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class Customerbody extends StatefulWidget {
  final Customermodel customer;

  const Customerbody({super.key, required this.customer});

  @override
  State<Customerbody> createState() => _CustomerbodyState();
}

class _CustomerbodyState extends State<Customerbody> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 10,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(text: 'Hello, ', style: Fontstyle.disFront(28)),
              TextSpan(
                text: widget.customer.name,
                style: Fontstyle.nameFront(28),
              ),
              WidgetSpan(
                alignment: PlaceholderAlignment.bottom,
                child: Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Image.asset(IconStyle.happyListingIcon(), scale: 12),
                ),
              ),
            ],
          ),
        ),
        Obx(
          () => Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Customerinfo(customer: widget.customer),
          ),
        ),
      ],
    );
  }
}
