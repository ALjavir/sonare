import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/feature/cart/cart_Contoller/addItemCartGetX.dart';
import 'package:sonare/feature/cart/model/cartItemModel.dart';
import 'package:sonare/style/font.dart';

class CartitemWidget3PriceQuanbutton extends StatefulWidget {
  final String name;
  final String itemType;
  final int originalPrice;
  final int discountPrice;
  final int itemQuantity;
  final int selectedQuantity;
  final int selectedPrice;
  const CartitemWidget3PriceQuanbutton({
    super.key,
    required this.originalPrice,
    required this.discountPrice,
    required this.itemQuantity,
    required this.selectedQuantity,
    required this.name,
    required this.selectedPrice,
    required this.itemType,
  });

  @override
  State<CartitemWidget3PriceQuanbutton> createState() =>
      _CartitemWidget3PriceQuanbuttonState();
}

class _CartitemWidget3PriceQuanbuttonState
    extends State<CartitemWidget3PriceQuanbutton> {
  final bcagx = Get.put(Additemcartgetx());
  @override
  Widget build(BuildContext context) {
    CartItemModel item = bcagx.cartItems.firstWhere(
      (e) => e.name == widget.name && e.type == widget.itemType,
    );
    RxInt selectedPrice = item.selectedPrice.obs;
    //print('This is from ui page: $selectedPrice');
    RxInt finalquantity = item.selectedquantity.obs;

    RxInt firstPrice = 0.obs;
    RxInt lastPrice = 0.obs;

    if (widget.discountPrice != 0) {
      firstPrice = widget.discountPrice.obs;
      lastPrice = widget.discountPrice.obs;
    } else {
      firstPrice = widget.originalPrice.obs;
      lastPrice = widget.originalPrice.obs;
    }

    updateitem() {
      bcagx.updateItem(
        widget.name,
        lastPrice.value,
        finalquantity.value,
        widget.itemType,
      );
      //selectedPrice = lastPrice;
      //print(lastPrice);
    }

    priceInc(int quantity) {
      int tempPrice = firstPrice.value;
      lastPrice.value = tempPrice * quantity;
      firstPrice.value = tempPrice;
      updateitem();
    }

    priceDec(int quantity) {
      int tempPrice = firstPrice.value;
      lastPrice.value = tempPrice * quantity;
      firstPrice.value = tempPrice;
      updateitem();
    }

    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          widget.discountPrice == 0
              ? selectedPrice == 0
                    ? Text(
                        "\$" + lastPrice.toString(),
                        style: Fontstyle.priceFront(20),
                      )
                    : Text(
                        "\$" + selectedPrice.toString(),
                        style: Fontstyle.priceFront(20),
                      )
              : Column(
                  children: [
                    Text(
                      "\$" + widget.originalPrice.toString(),
                      style: TextStyle(
                        color: Colors.black,
                        decorationColor: Colors.red,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    selectedPrice == 0
                        ? Text(
                            "\$" + lastPrice.toString(),
                            style: Fontstyle.priceFront(20),
                          )
                        : Text(
                            "\$" + selectedPrice.toString(),
                            style: Fontstyle.priceFront(20),
                          ),
                  ],
                ),
          item.abalityStatus == 'soldOut'
              ? Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          spreadRadius: 1,
                          offset: const Offset(0, 0),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      "SOLD OUT",
                      style: Fontstyle.thumbnile(
                        16,
                        Colors.white,
                        FontWeight.bold,
                      ),
                    ),
                  ),
                )
              : Container(
                  child: Center(
                    child: Obx(
                      () => Row(
                        spacing: 0.0,
                        children: [
                          InkWell(
                            onTap: () {
                              if (finalquantity > 1) {
                                finalquantity--;
                                priceDec(finalquantity.value);
                                print("${widget.name} - ${widget.itemType}");
                              }
                              //print("${widget.name} - ${widget.itemType}");
                            },
                            child: Icon(Icons.remove),
                          ),
                          Card(
                            color: Colors.white,
                            child: Container(
                              height: 30,
                              width: 40,
                              child: Center(
                                child: Text(finalquantity.toString()),
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              if (finalquantity < widget.itemQuantity) {
                                finalquantity++;
                                priceInc(finalquantity.value);
                                print("${widget.name} - ${widget.itemType}");
                              }
                            },
                            child: Icon(Icons.add),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
