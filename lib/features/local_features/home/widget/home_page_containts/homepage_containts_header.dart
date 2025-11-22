import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/navigation/routes/routes_controller.dart';
import 'package:sonare/theme/style/font.dart';
import 'package:sonare/theme/style/icon.dart';

class HomePageContaintsHeader extends StatefulWidget {
  final String headText;
  final String bodyText;
  final String linkText;
  final String catagoryPath;
  const HomePageContaintsHeader({
    super.key,
    required this.headText,
    required this.bodyText,
    required this.linkText,
    required this.catagoryPath,
  });

  @override
  State<HomePageContaintsHeader> createState() =>
      _HomePageContaintsHeaderState();
}

class _HomePageContaintsHeaderState extends State<HomePageContaintsHeader> {
  final routesController = Get.put(RoutesController());
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        //routesController.product(productModel, productPath)
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: widget.headText,
                style: Fontstyle.thumbnile(30, Colors.black, FontWeight.bold),
              ),
              TextSpan(
                text: widget.bodyText,
                style: Fontstyle.thumbnile(20, Colors.black45, FontWeight.bold),
              ),
              TextSpan(
                text: ' ${widget.linkText} ',
                style: Fontstyle.thumbnile(
                  20,
                  Color(0xffCA1212),
                  FontWeight.bold,
                ),
              ),
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Image.asset(
                  IconStyle.rightIcon(),
                  color: Color(0xffCA1212),
                  scale: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
