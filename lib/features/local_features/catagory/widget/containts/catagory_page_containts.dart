import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:sonare/features/golobal_features/controller/product_smart_price/product_smart_price_controller.dart';
import 'package:sonare/features/golobal_features/widget/error/error_image.dart';
import 'package:sonare/animation/loading/loading.dart';
import 'package:sonare/features/local_features/catagory/controller/catagory_controller.dart';
import 'package:sonare/features/local_features/products/model/product_model.dart';
import 'package:sonare/navigation/routes/routes_controller.dart';
import 'package:sonare/theme/style/font.dart';
import 'package:sonare/theme/style/icon.dart';

class CatagoryPageContaints extends StatefulWidget {
  final String productPath;
  final RxString sortBy;
  final CatagoryController catagoryController;
  const CatagoryPageContaints({
    super.key,
    required this.productPath,
    required this.sortBy,
    required this.catagoryController,
  });

  @override
  State<CatagoryPageContaints> createState() => _CatagoryPageContaintsState();
}

class _CatagoryPageContaintsState extends State<CatagoryPageContaints> {
  final ProductSmartPriceController productSmartPriceController = Get.find();
  final routesController = Get.put(RoutesController());
  @override
  Widget build(BuildContext context) {
    print('This is sortBy from ui: ${widget.sortBy}');
    return Obx(
      () => FutureBuilder<List<ProductModel>?>(
        //----------Fatching the the Product 'productPath' = prodeuct name----------//
        future: widget.catagoryController.fetchProductData(
          widget.productPath,
          widget.sortBy.value,
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Padding(padding: const EdgeInsets.all(20), child: Loading());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error is found: ${snapshot.error}'));
          } else if (snapshot.data!.isEmpty || snapshot.data == null) {
            return Center(child: Text('No data found'));
          } else {
            //----------Showing the product in listView.builder----------//
            return ListView.builder(
              shrinkWrap: true,
              physics: ScrollPhysics(),
              padding: EdgeInsets.all(10),
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final item = snapshot.data![index];
                productSmartPriceController.priceAndSoldOutFun(item, index);

                return Padding(
                  padding: const EdgeInsets.all(10),
                  child: InkWell(
                    //----------Sending the clicked item and its type1 original price and Quantity to body----------//
                    onTap: () {
                      routesController.product(item, widget.productPath);
                      // Get.to(() => ProductpageBody(
                      //       item: item,
                      //       productPath: widget.productPath,
                      //     ));
                    },
                    //----------Item in card----------//
                    child: Hero(
                      transitionOnUserGestures: true,
                      flightShuttleBuilder:
                          (
                            flightContext,
                            animation,
                            flightDirection,
                            fromHeroContext,
                            toHeroContext,
                          ) {
                            return ScaleTransition(
                              scale: animation.drive(
                                Tween(
                                  begin: 0.8,
                                  end: 1.0,
                                ).chain(CurveTween(curve: Curves.easeIn)),
                              ),
                              child: toHeroContext.widget,
                            );
                          },
                      tag: CachedNetworkImage(
                        height: 200,
                        width: 300,
                        alignment: Alignment.center,
                        imageUrl: item.image![0],
                        fit: BoxFit.contain,
                        placeholder: (context, url) => Center(
                          child: CircularProgressIndicator(
                            color: Colors.black54,
                          ),
                        ),
                        errorWidget: (context, url, error) => ErrorImage(),
                      ),
                      child: Container(
                        height: 460,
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
                                            ErrorImage(),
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
                                    style: Fontstyle.dis2front(
                                      16,
                                      Colors.black45,
                                    ),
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
                                                  '${productSmartPriceController.originalPrice[index] ?? 0}\$',
                                                  textAlign: TextAlign.center,
                                                  style: Fontstyle.priceFront(
                                                    22,
                                                  ),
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
                                                        '\$${productSmartPriceController.originalPrice[index] ?? 0}',
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color: Colors.black,
                                                      decorationColor:
                                                          Colors.red,
                                                      decoration: TextDecoration
                                                          .lineThrough,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text:
                                                        ' ${productSmartPriceController.discountlPrices[index] ?? 0}\$',
                                                    style: Fontstyle.priceFront(
                                                      22,
                                                    ),
                                                  ),
                                                  WidgetSpan(
                                                    alignment:
                                                        PlaceholderAlignment
                                                            .bottom,
                                                    child: Container(
                                                      height: 30,
                                                      width: 30,
                                                      decoration: BoxDecoration(
                                                        image: DecorationImage(
                                                          colorFilter:
                                                              ColorFilter.mode(
                                                                Colors.red,
                                                                BlendMode
                                                                    .srcATop,
                                                              ),
                                                          image: AssetImage(
                                                            IconStyle.dicountIcon(),
                                                          ),
                                                        ),
                                                      ),
                                                      alignment: Alignment
                                                          .bottomCenter,
                                                      child: Text(
                                                        "\$",
                                                        style:
                                                            Fontstyle.dis2front(
                                                              16,
                                                              Colors.white,
                                                            ),
                                                      ),
                                                    ),

                                                    // Image.asset(
                                                    //   IconStyle.dicountIcon(),
                                                    //   color: Colors.red,
                                                    //   scale: 18,
                                                  ),
                                                ],
                                              ),
                                            ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            productSmartPriceController
                                        .soldOutIndicator[index] ==
                                    true
                                ? Container(
                                    decoration: BoxDecoration(
                                      color: Colors.black45,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    alignment: Alignment.center,
                                    height: double.maxFinite,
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
                                      height: 80,
                                      width: 80,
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "${item.discountPercent.toString()}",
                                            style: Fontstyle.dis2front(
                                              22,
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
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
