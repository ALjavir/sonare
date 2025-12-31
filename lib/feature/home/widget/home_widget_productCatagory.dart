// ignore_for_file: must_be_immutable

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/feature/product/model/productModel.dart';
import 'package:sonare/feature/product/pages/productPage_body.dart';
import 'package:sonare/feature/product/product_Contoller/mainPageProductGetXFun.dart';
import 'package:sonare/global/widget/errors/errorWidget_Image.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class HomeWidgetProductcatagory extends StatefulWidget {
  final List<productModel> ItemList;
  final String path;

  const HomeWidgetProductcatagory({
    super.key,
    required this.ItemList,
    required this.path,
  });

  @override
  State<HomeWidgetProductcatagory> createState() =>
      _HomeWidgetProductcatagoryState();
}

class _HomeWidgetProductcatagoryState extends State<HomeWidgetProductcatagory> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose(); // always dispose controllers!
    super.dispose();
  }

  final mppgf = Get.put(Mainpageproductgetxfun());

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 450,
      color: Colors.white,
      child: RawScrollbar(
        radius: Radius.circular(12),
        controller: _scrollController,
        thickness: 2,
        thumbVisibility: false,
        mainAxisMargin: 10,
        thumbColor: Colors.black54,
        child: ListView.builder(
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          controller: _scrollController,
          physics: const ClampingScrollPhysics(),
          itemCount: widget.ItemList.length,
          itemBuilder: (context, index) {
            final item = widget.ItemList[index];
            mppgf.priceAndSoldOutFun(item, index);
            return Padding(
              padding: const EdgeInsets.all(10),
              child: InkWell(
                //----------Sending the clicked item and its type1 original price and Quantity to body----------//
                onTap: () {
                  Get.to(
                    () => ProductpageBody(item: item, productPath: widget.path),
                    preventDuplicates: false,
                  );
                },
                //----------Item in card----------//
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 4,
                        spreadRadius: 1,
                        offset: const Offset(0, 0),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  width: 280,
                  child: Stack(
                    alignment: Alignment.topRight,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          spacing: 2,
                          children: [
                            //----------Item image----------//
                            Expanded(
                              flex: 1,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: CachedNetworkImage(
                                  // height: 240,
                                  // width: 240,
                                  alignment: Alignment.center,
                                  imageUrl: item.image![0],
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Center(
                                    child: CircularProgressIndicator(
                                      color: Colors.black54,
                                    ),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      ErrorwidgetImage(),
                                ),
                              ),
                            ),
                            Text(
                              item.bardname!,
                              textAlign: TextAlign.center,
                              style: Fontstyle.brandnameFront(20),
                            ),
                            Text(
                              item.name,
                              maxLines: 2,
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                              style: Fontstyle.nameFront(22),
                            ),
                            Text(
                              item.tagline!,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: Fontstyle.dis2front(16, Colors.black45),
                            ),
                            /////////////////////////////////////////////////////////////
                            SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 5,
                              children: [
                                //----------If no discount in item then show original Price----------//
                                item.discountPercent == 0
                                    ? Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        spacing: 5,
                                        children: [
                                          Image.asset(
                                            alignment: Alignment.center,
                                            IconStyle.priceIcon(),
                                            scale: 18,
                                            color: Colors.red,
                                          ),
                                          Text(
                                            '${mppgf.originalPrice[index] ?? 0}\$',
                                            textAlign: TextAlign.center,
                                            style: Fontstyle.priceFront(22),
                                          ),
                                        ],
                                      )
                                    //----------else show Original then discount price----------//
                                    : RichText(
                                        textAlign: TextAlign.center,
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text:
                                                  '\$${mppgf.originalPrice[index] ?? 0}',
                                              style: TextStyle(
                                                color: Colors.black,
                                                decorationColor: Colors.red,
                                                decoration:
                                                    TextDecoration.lineThrough,
                                              ),
                                            ),
                                            TextSpan(
                                              text:
                                                  ' ${mppgf.discountlPrices[index] ?? 0}\$',
                                              style: Fontstyle.priceFront(22),
                                            ),
                                            WidgetSpan(
                                              alignment:
                                                  PlaceholderAlignment.bottom,
                                              child: Container(
                                                height: 30,
                                                width: 30,
                                                decoration: BoxDecoration(
                                                  image: DecorationImage(
                                                    colorFilter:
                                                        ColorFilter.mode(
                                                          Colors.red,
                                                          BlendMode.srcATop,
                                                        ),
                                                    image: AssetImage(
                                                      IconStyle.dicountIcon(),
                                                    ),
                                                  ),
                                                ),
                                                alignment:
                                                    Alignment.bottomCenter,
                                                child: Text(
                                                  "\$",
                                                  style: Fontstyle.dis2front(
                                                    16,
                                                    Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      ///////////////////
                      mppgf.soldOutIndicator[index] == true
                          ? Container(
                              decoration: BoxDecoration(
                                color: Colors.black45,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              alignment: Alignment.center,
                              // height: 320,
                              width: double.maxFinite,
                              child: Text(
                                "SOLD OUT",
                                style: Fontstyle.thumbnile(
                                  40,
                                  Colors.red,
                                  FontWeight.bold,
                                ),
                              ),
                            )
                          : SizedBox.shrink(),

                      //----------if item have dicount show discount in top-right of the card----------//
                      item.discountPercent != 0
                          ? Padding(
                              padding: const EdgeInsets.only(top: 0),
                              child: Container(
                                height: 65,
                                width: 65,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    colorFilter: ColorFilter.mode(
                                      Colors.red,
                                      BlendMode.srcATop,
                                    ),
                                    image: AssetImage(
                                      IconStyle.itemdiscountBackIcon(),
                                    ),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "${item.discountPercent.toString()}",
                                      style: Fontstyle.dis2front(
                                        18,
                                        Colors.white,
                                      ),
                                    ),
                                    Image.asset(
                                      IconStyle.itemdicountperIcon(),
                                      scale: 36,
                                      color: Colors.white70,
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : SizedBox.shrink(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
