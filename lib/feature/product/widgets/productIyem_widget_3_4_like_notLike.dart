import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:sonare/feature/product/model/productModel.dart';
import 'package:sonare/global/widget/animation/myAnimatedPhysicalModel.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class ProductiyemWidget34LikeNotlike extends StatefulWidget {
  final productModel item;
  const ProductiyemWidget34LikeNotlike({super.key, required this.item});

  @override
  State<ProductiyemWidget34LikeNotlike> createState() =>
      _ProductiyemWidget34LikeNotlikeState();
}

class _ProductiyemWidget34LikeNotlikeState
    extends State<ProductiyemWidget34LikeNotlike> {
  RxBool shouldAnimate_like_txt = true.obs;

  RxBool shouldAnimate_dlike_txt = true.obs;
  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      onExpansionChanged: (value) {
        shouldAnimate_like_txt = false.obs;

        shouldAnimate_dlike_txt = false.obs;
      },
      childrenPadding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
      minTileHeight: 60,
      initiallyExpanded: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        side: BorderSide(color: Colors.white, width: 0),
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      collapsedIconColor: Colors.black,
      iconColor: Colors.red,
      tilePadding: const EdgeInsets.fromLTRB(15, 13, 15, 8),
      leading: Transform.scale(
        scale: 1.4,
        child: Image.asset(IconStyle.itemldlIcon()),
      ),
      title: RichText(
        text: TextSpan(
          children: [
            TextSpan(text: "W", style: Fontstyle.dis2front(30, Colors.black)),
            TextSpan(
              text: "hat Audiophiles Love and Don’t Love About the ",
              style: Fontstyle.dis2front(20, Colors.black45),
            ),
            TextSpan(text: widget.item.name, style: Fontstyle.nameFront(20)),
          ],
        ),
      ),
      children: [
        InkWell(
          onTap: () {
            shouldAnimate_like_txt.value = true;

            shouldAnimate_dlike_txt.value = false;
          },
          child: Obx(() {
            return MyAnimatedPhysicalModel(
              shouldAnimate: shouldAnimate_like_txt.value,
              padding: 10,
              child: ListView.builder(
                itemCount: widget.item.likePart!.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(IconStyle.itemlikeIcon(), scale: 14),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                              child: Text(
                                widget.item.likePart![index],
                                softWrap: true,
                                overflow: TextOverflow.visible,
                                textAlign: TextAlign.justify,
                                style: Fontstyle.spcfront(18, Colors.black54),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Divider(
                        indent: 30,
                        endIndent: 15,
                        color: Colors.black12,
                        thickness: 1.5,
                      ),
                    ],
                  );
                },
              ),
            );
          }),
        ),
        Divider(thickness: 3, color: Colors.black12),
        InkWell(
          onTap: () {
            shouldAnimate_like_txt.value = false;

            shouldAnimate_dlike_txt.value = true;
          },
          child: Obx(() {
            return MyAnimatedPhysicalModel(
              shouldAnimate: shouldAnimate_dlike_txt.value,
              padding: 10,
              child: ListView.builder(
                itemCount: widget.item.whatNotLike!.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(IconStyle.itemdlikeIcon(), scale: 14),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                              child: Text(
                                widget.item.whatNotLike![index],
                                softWrap: true,
                                overflow: TextOverflow.visible,
                                textAlign: TextAlign.justify,
                                style: Fontstyle.spcfront(18, Colors.black54),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Divider(
                        indent: 30,
                        endIndent: 15,
                        color: Colors.black12,
                        thickness: 1.5,
                      ),
                    ],
                  );
                },
              ),
            );
          }),
        ),
      ],
    );
  }
}
