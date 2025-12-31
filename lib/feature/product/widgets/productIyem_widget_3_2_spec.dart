import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:sonare/feature/product/model/productModel.dart';
import 'package:sonare/global/widget/animation/myAnimatedPhysicalModel.dart';
import 'package:sonare/global/widget/errors/errorWidget_Image.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class ProductiyemWidget32Spec extends StatefulWidget {
  final productModel item;
  const ProductiyemWidget32Spec({super.key, required this.item});

  @override
  State<ProductiyemWidget32Spec> createState() =>
      _ProductiyemWidget32SpecState();
}

class _ProductiyemWidget32SpecState extends State<ProductiyemWidget32Spec> {
  RxBool shouldAnimate = true.obs;
  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      onExpansionChanged: (value) {
        shouldAnimate.value = false;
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
        child: Image.asset(IconStyle.specificationsIcon()),
      ),
      title: RichText(
        text: TextSpan(
          children: [
            TextSpan(text: "I", style: Fontstyle.dis2front(30, Colors.black)),
            TextSpan(
              text: "nside the acoustics of the ",
              style: Fontstyle.dis2front(20, Colors.black45),
            ),
            TextSpan(text: widget.item.name, style: Fontstyle.nameFront(20)),
          ],
        ),
      ),
      children: [
        InkWell(
          onTap: () {
            shouldAnimate.value = true;
          },
          child: Obx(() {
            return MyAnimatedPhysicalModel(
              padding: 10,
              shouldAnimate: shouldAnimate.value,
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: CachedNetworkImage(
                      alignment: Alignment.center,
                      imageUrl: widget.item.specImg!,
                      fit: BoxFit.cover,
                      width: 350,
                      placeholder: (context, url) => Center(
                        child: CircularProgressIndicator(
                          color: const Color.fromRGBO(0, 0, 0, 0.541),
                        ),
                      ),
                      errorWidget: (context, url, error) => ErrorwidgetImage(),
                    ),
                  ),
                  ListView.builder(
                    padding: EdgeInsets.all(10),
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: widget.item.spec!.length,
                    itemBuilder: (context, index) {
                      final Speclist = widget.item.spec![index].toLowerCase();
                      String imgPath = "";
                      if (Speclist.contains("impedance") ||
                          Speclist.contains("adaptive Impedance")) {
                        imgPath = IconStyle.spc_omegaIcon();
                      } else if (Speclist.contains("output")
                      //  ||
                      //     Speclist.contains("2.5") ||
                      //     Speclist.contains("3.5") ||
                      //     Speclist.contains("4.4") ||
                      //     Speclist.contains("type-c")
                      ) {
                        imgPath = IconStyle.spc_connIcon();
                      } else if (Speclist.contains("input")
                      // ||
                      //     Speclist.contains("0.78") ||
                      //     Speclist.contains("mmcx")
                      ) {
                        imgPath = IconStyle.spc_plugIcon();
                      } else if (Speclist.contains("driver") ||
                          Speclist.contains("dd") ||
                          Speclist.contains("ba") ||
                          Speclist.contains("est")) {
                        imgPath = IconStyle.spc_driverIcon();
                      } else if (Speclist.contains("thd")) {
                        imgPath = IconStyle.spc_thdIcon();
                      } else if (Speclist.contains("isolation")) {
                        imgPath = IconStyle.spc_isolationIcon();
                      } else if (Speclist.contains("frequency")) {
                        imgPath = IconStyle.spc_frecIcon();
                      } else if (Speclist.contains("weight") ||
                          Speclist.contains("design")) {
                        imgPath = IconStyle.spc_weightIcon();
                      } else if (Speclist.contains("sensitivity")) {
                        imgPath = IconStyle.spc_dbIcon();
                      } else if (Speclist.contains('dimension') ||
                          Speclist.contains('dimentions') ||
                          Speclist.contains('size')) {
                        imgPath = IconStyle.spc_dimentionIcon();
                      } else if (Speclist.contains('chip')) {
                        imgPath = IconStyle.spc_chipsetIcon();
                      } else if (Speclist.contains('button')) {
                        imgPath = IconStyle.spc_ButtonIcon();
                      } else if (Speclist.contains('light')) {
                        imgPath = IconStyle.spc_lightIcon();
                      } else if (Speclist.contains('apps')) {
                        imgPath = IconStyle.spc_appsIcon();
                      } else if (Speclist.contains('sampling') ||
                          Speclist.contains('sample')) {
                        imgPath = IconStyle.spc_samplingIcon();
                      }

                      return Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset(
                                imgPath,
                                scale: 20,
                                color: Color.fromARGB(160, 0, 0, 255),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    10,
                                    0,
                                    10,
                                    0,
                                  ),
                                  child: Text(
                                    Speclist,
                                    softWrap: true,
                                    overflow: TextOverflow.visible,
                                    style: Fontstyle.spcfront(
                                      18,
                                      Colors.black54,
                                    ),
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
                ],
              ),
            );
          }),
        ),
      ],
    );
  }
}
