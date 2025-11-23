import 'package:flutter/material.dart';
import 'package:sonare/features/local_features/catagory/controller/catagory_controller.dart';
import 'package:sonare/theme/style/font.dart';

class CatagoryPageHeader extends StatefulWidget {
  final String catagoryPath;

  final CatagoryController catagoryController;
  const CatagoryPageHeader({
    super.key,

    required this.catagoryController,
    required this.catagoryPath,
  });

  @override
  State<CatagoryPageHeader> createState() => _CatagoryPageHeaderState();
}

class _CatagoryPageHeaderState extends State<CatagoryPageHeader> {
  @override
  Widget build(BuildContext context) {
    final data = widget.catagoryController.getCategoryHeader(
      widget.catagoryPath,
    );
    return Column(
      children: [
        Container(
          alignment: Alignment.bottomLeft,
          padding: EdgeInsets.all(10),
          height: 300,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(0),
            boxShadow: [
              BoxShadow(
                color: Colors.black45,
                blurRadius: 4,
                spreadRadius: 1,
                offset: const Offset(0, 0),
              ),
            ],
            image: DecorationImage(
              colorFilter: ColorFilter.mode(Colors.black45, BlendMode.darken),
              image: AssetImage(data.headerImage),
              fit: BoxFit.cover,
            ),
          ),
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: data.titleText,
                  style: Fontstyle.thumbnile(
                    44,
                    Color(0xffCA1212),
                    FontWeight.normal,
                  ),
                ),
                TextSpan(
                  text: data.subTitleText,
                  style: Fontstyle.thumbnile(
                    22,
                    Colors.white,
                    FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(0, 20, 0, 5),
          child: Row(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                data.icon,
                scale: 5,
                // color: Color(0xffCA1212),
              ),
              RichText(
                text: TextSpan(
                  text: data.catagoryPath,
                  style: Fontstyle.thumbnile(28, Colors.black, FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
