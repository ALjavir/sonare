import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/feature/cart/cart_Contoller/addItemCartGetX.dart';
import 'package:sonare/feature/cart/model/cartItemModel.dart';
import 'package:sonare/feature/cart/widgets/cartItem_widget_1_img.dart';
import 'package:sonare/feature/cart/widgets/cartItem_widget_2_Name_typ_rvB.dart';
import 'package:sonare/feature/cart/widgets/cartItem_widget_3_price_quanButton.dart';
import 'package:sonare/style/font.dart';
import 'package:wx_divider/wx_divider.dart';

class CartpageBody extends StatefulWidget {
  final List<CartItemModel> cartItemsChecked;

  const CartpageBody({super.key, required this.cartItemsChecked});

  @override
  State<CartpageBody> createState() => _CartpageBodyState();
}

class _CartpageBodyState extends State<CartpageBody> {
  final bcagx = Get.put(Additemcartgetx());
  @override
  Widget build(BuildContext context) {
    return widget.cartItemsChecked.isNotEmpty
        ? Obx(
            () => ListView.separated(
              padding: const EdgeInsets.only(bottom: 80),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.cartItemsChecked.length,
              separatorBuilder: (BuildContext context, int index) {
                return WxDivider(
                  pattern: WxDivider.dashed,
                  thickness: 1,
                  color: Colors.black12,
                );
              },
              itemBuilder: (context, index) {
                final item = widget.cartItemsChecked[index];
                //  print(item.abalityStatus);

                return Padding(
                  padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                  child: Stack(
                    children: [
                      Container(
                        padding: const EdgeInsets.fromLTRB(8, 8, 4, 8),
                        //height: 150,
                        // decoration: BoxDecoration(
                        //   color: Colors.white,
                        //   borderRadius: BorderRadius.circular(12),
                        //   boxShadow: [
                        //     BoxShadow(
                        //       color: Colors.black26,
                        //       blurRadius: 1,
                        //       spreadRadius: 0,
                        //       offset: const Offset(0, 0),
                        //     ),
                        //   ],
                        // ),
                        //elevation: 0.0,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CartitemWidget1Img(imgUrl: item.image),
                            Expanded(
                              flex: 2,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CartitemWidget2NameTypRvb(
                                      name: item.name,
                                      type: item.selectedItemtypeString,
                                      itemType: item.type,
                                    ),
                                    CartitemWidget3PriceQuanbutton(
                                      name: item.name,
                                      originalPrice: item.originalPrice,
                                      discountPrice: item.discountPrice,
                                      itemQuantity: item.originalquantity,
                                      selectedQuantity: item.selectedquantity,
                                      selectedPrice: item.selectedPrice,
                                      itemType: item.type,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          )
        : Center(
            child: Text(
              "Cart is Empty",
              style: Fontstyle.dis2front(20, Colors.black),
            ),
          );
  }
}
