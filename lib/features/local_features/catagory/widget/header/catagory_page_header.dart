import 'package:flutter/material.dart';
import 'package:sonare/features/local_features/catagory/model/catagory_model.dart';
import 'package:sonare/theme/style/font.dart';

class CatagoryPageHeader extends StatefulWidget {
  final CatagoryModel? catagoryModel;
  const CatagoryPageHeader({super.key, this.catagoryModel});

  @override
  State<CatagoryPageHeader> createState() => _CatagoryPageHeaderState();
}

class _CatagoryPageHeaderState extends State<CatagoryPageHeader> {
  @override
  Widget build(BuildContext context) {
    return Container(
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
          image: AssetImage(widget.catagoryModel!.headerImage),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: widget.catagoryModel!.titleText,
                  style: Fontstyle.thumbnile(
                    44,
                    Color(0xffCA1212),
                    FontWeight.normal,
                  ),
                ),
                TextSpan(
                  text: widget.catagoryModel!.subTitleText,
                  style: Fontstyle.thumbnile(
                    22,
                    Colors.white,
                    FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
