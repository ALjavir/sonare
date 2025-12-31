// ignore_for_file: deprecated_member_use

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sonare/feature/cart/cart_Contoller/addItemCartGetX.dart';
import 'package:sonare/feature/cart/pages/cartPage_main.dart';
import 'package:sonare/feature/home/widget/home_widget_productCatagory.dart';
import 'package:sonare/feature/product/model/productModel.dart';
import 'package:sonare/feature/product/widgets/productItem_widget_1_img.dart';
import 'package:sonare/feature/product/widgets/productItem_widget_2_price.dart';
import 'package:sonare/feature/product/widgets/productIyem_widget_3_Info.dart';
import 'package:sonare/global/conroller/productDataFachingGetX.dart';
import 'package:sonare/global/widget/animation/animationDelay.dart';
import 'package:sonare/global/widget/animation/myAnimatedPhysicalModel.dart';
import 'package:sonare/global/widget/errors/errorWidget_Image.dart';
import 'package:sonare/global/widget/loading/loading.dart';
import 'package:sonare/navigation/AppBar/AppBar.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class ProductpageBody extends StatefulWidget {
  final String productPath;
  final productModel item;

  const ProductpageBody({
    super.key,
    required this.item,
    required this.productPath,
  });

  @override
  State<ProductpageBody> createState() => _ProductpageBodyState();
}

class _ProductpageBodyState extends State<ProductpageBody> {
  /////////////////////////////////////////////////////////////singleChildScrollView_Contoller part///////////////////////////
  // RxBool priceWidget = true.obs;
  /////////////////////////////////////////////////item technical part start//////////////////////////////////////////
  // bool get wantKeepAlive => true;
  final bcagx = Get.put(Additemcartgetx());

  final pdfgx = Get.put(Productdatafachinggetx());

  @override
  Widget build(BuildContext context) {
    List<productModel> alsoLikeList = [];
    if (widget.productPath == 'iemPath') {
      alsoLikeList = pdfgx.iemItemList;
    } else if (widget.productPath == 'HeadphonePath') {
      alsoLikeList = pdfgx.headphoneItemList;
    } else if (widget.productPath == 'potableDacPath') {
      alsoLikeList = pdfgx.potableDACNAMPItemList;
    }

    /////////////////////////////////////////////////////////////////////////

    final type1Length = widget.item.typesList[0].value.length;
    final type1 = widget.item.typesList[0].value;

    int type1OriginalPrice = type1[type1Length - 2];
    int type1DiscountPrice = 0;
    int type1Quantity = type1[type1Length - 1];

    List<String> type1String = [];
    for (var i in type1) {
      if (i is String) {
        type1String.add(i);
      }
    }

    if (widget.item.discountPercent == 0) {
      type1DiscountPrice = 0;
    } else {
      type1DiscountPrice =
          (type1OriginalPrice * (1 - widget.item.discountPercent! / 100))
              .round();
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: Appbar(
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Image.asset(IconStyle.backIcon(), scale: 16),
        ),
        action: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Obx(
              () => InkWell(
                onTap: () async {
                  Get.dialog(Center(child: Loading()));

                  await bcagx.placeTheOrder(false);

                  Get.back();

                  Get.to(() => CartpageMain(cartItemsChecked: bcagx.cartItems));
                },
                child: bcagx.cartItems.isEmpty
                    ? Image.asset(IconStyle.CartEmtyIcon(), scale: 16)
                    : Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.asset(
                            IconStyle.CartFinalIcon(),
                            scale: 16,
                            color: Color(0xffCA1212),
                          ),
                          Text(
                            "${bcagx.cartItems.length}  ".toString(),
                            style: Fontstyle.dis2front(18, Colors.white),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Hero(
              tag: CachedNetworkImage(
                height: 200,
                width: 300,
                alignment: Alignment.center,
                imageUrl: widget.item.image![0],
                fit: BoxFit.cover,
                placeholder: (context, url) => Center(
                  child: CircularProgressIndicator(color: Colors.black54),
                ),
                errorWidget: (context, url, error) => ErrorwidgetImage(),
              ),
              child: Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Animationdelay(
                    delay: Duration(milliseconds: 0),
                    child: ProductpageWidget1Img(
                      imageList: widget.item.image!,
                      item: widget.item,
                    ),
                  ),
                  Animationdelay(
                    delay: Duration(microseconds: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: MyAnimatedPhysicalModel(
                        padding: 10,
                        shouldAnimate: true,
                        child: ProductpageWidget2Price(
                          item: widget.item,
                          type1discountPrice: type1DiscountPrice,
                          type1originalPrice: type1OriginalPrice,
                          type1Quantity: type1Quantity,
                          type1String: type1String,
                          productPath: widget.productPath,
                        ),
                      ),
                    ),
                  ),
                  Animationdelay(
                    delay: Duration(milliseconds: 20),
                    child: ProductpageWidget3Info(item: widget.item),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "   Y",
                              style: Fontstyle.dis2front(38, Colors.black),
                            ),
                            TextSpan(
                              text: "ou Might Also Like  ",
                              style: Fontstyle.dis2front(28, Colors.black45),
                            ),
                            WidgetSpan(
                              alignment: PlaceholderAlignment.bottom,
                              child: Image.asset(
                                IconStyle.loveIcon(),
                                scale: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Animationdelay(
                        delay: Duration(milliseconds: 20),
                        child: HomeWidgetProductcatagory(
                          ItemList: alsoLikeList,
                          path: widget.productPath,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 50),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: Container(
                color: Colors.transparent,
                width: double.infinity,
                child: TextButton(
                  onPressed: () {
                    // for (var i in bcagx.cartItems) {
                    //   print("${i.name} ${i.type} ${i.selectedItemtypeString}");
                    // }
                    bcagx.itemAddCartFun(bcagx.selectedItem, context);
                    // priceWidget.value = true;
                  },
                  child: Text(
                    "Add To Cart",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.rosarivo(
                      textStyle: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                  style: TextButton.styleFrom(
                    backgroundColor: Color(0xff0000ff),
                    textStyle: const TextStyle(fontSize: 20),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
