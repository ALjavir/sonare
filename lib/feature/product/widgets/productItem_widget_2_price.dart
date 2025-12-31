// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/feature/cart/cart_Contoller/addItemCartGetX.dart';
import 'package:sonare/feature/cart/model/cartItemModel.dart';
import 'package:sonare/feature/product/model/productModel.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class ProductpageWidget2Price extends StatefulWidget {
  final productModel item;
  final int type1discountPrice;
  final int type1originalPrice;
  final int type1Quantity;
  final List<String> type1String;
  final String productPath;

  ProductpageWidget2Price({
    super.key,
    required this.item,
    required this.type1discountPrice,
    required this.type1originalPrice,
    required this.type1Quantity,
    required this.type1String,
    required this.productPath,
  });

  @override
  State<ProductpageWidget2Price> createState() =>
      _ProductpageWidget2PriceState();
}

class _ProductpageWidget2PriceState extends State<ProductpageWidget2Price> {
  final bcagx = Get.put(Additemcartgetx());
  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    RxInt discountPrice = widget.type1discountPrice.obs;
    RxInt originalPrice = widget.type1originalPrice.obs;
    RxInt itemQuantity = widget.type1Quantity.obs;
    RxInt colorFor = 0.obs;
    RxString selectedItemtype = 'type1'.obs;
    RxList<String> type1String = widget.type1String.obs;

    // int selectedItemQuantity = itemQuantity.value;
    // String selectedItemName = item.name;
    // int selectedItemoriginalPrice = originalPrice.value;
    // int selectedItemdiscountPrice = discountPrice.value;
    // String finalSelectedItemtype = selectedItemtype.value;

    // bcagx.setSelectedItem(
    //   name: item.name,
    //   selectedquantity: 1,
    //   originalPrice: originalPrice.value,
    //   discountPrice: discountPrice.value,
    //   type: selectedItemtype.value,
    //   originalquantity: itemQuantity.value,
    // );
    //bcagx.showItem();

    String iconName = '';
    double size = 14;

    if (widget.productPath == 'iemPath') {
      iconName = IconStyle.itemIEMIcon();
      size = 10;
    } else if (widget.productPath == 'HeadphonePath') {
      iconName = IconStyle.itemheadphoneIcon();
      size = 14;
    } else if (widget.productPath == 'potableDacPath') {
      iconName = IconStyle.itemDACIcon();
      size = 12;
    }

    bcagx.selectedItem = CartItemModel(
      name: item.name,
      brandName: item.bardname!,
      originalquantity: itemQuantity.value,
      selectedquantity: 1,
      originalPrice: originalPrice.value,
      discountPrice: discountPrice.value,
      selectedPrice: 0,
      type: selectedItemtype.value,
      image: item.image!.first,
      selectedItemtypeString: type1String,
      productPath: widget.productPath,
      abalityStatus: 'ok',
    );

    return Column(
      spacing: 5,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            children: [
              TextSpan(
                text: item.bardname,
                style: Fontstyle.brandnameFront(22),
              ),
              WidgetSpan(
                alignment: PlaceholderAlignment.bottom,
                child: Image.asset(IconStyle.brandIcon(), scale: 16),
              ),
            ],
          ),
        ),
        RichText(
          text: TextSpan(
            children: [
              WidgetSpan(
                alignment: PlaceholderAlignment.bottom,
                child: Image.asset(
                  iconName,
                  scale: size,
                  color: Color.fromARGB(190, 0, 0, 255),
                ),
              ),
              TextSpan(text: " ${item.name}", style: Fontstyle.nameFront(28)),
            ],
          ),
        ),
        Obx(
          () => Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                IconStyle.priceIcon(),
                scale: 18,
                color: Color(0xffCA1212),
              ),
              SizedBox(width: 5),
              item.discountPercent == 0
                  ? Text(
                      '${originalPrice.toString()}\$',
                      style: Fontstyle.priceFront(26),
                    )
                  : Text(
                      '${originalPrice.toString()}\$',
                      style: TextStyle(
                        color: Colors.black,
                        decorationColor: Color(0xffCA1212),
                        decoration: TextDecoration.lineThrough,
                        fontSize: 20,
                      ),
                    ),
              item.discountPercent != 0
                  ? Text(
                      '  ${discountPrice.toString()}\$',
                      style: Fontstyle.priceFront(26),
                    )
                  : SizedBox.shrink(),
              // itemQuantity == 0
              //     ? Text(
              //         '  Sold Out',
              //         style: Fontstyle.priceFront(22),
              //       )
              //     : SizedBox.shrink(),
              // Text(
              //   '  ${discountPrice.toString()}\$',
              //   style: Fontstyle.priceFront(24),
              // )
            ],
          ),
        ),
        item.discountPercent != 0
            ? Obx(
                () => Padding(
                  padding: const EdgeInsets.fromLTRB(0, 6, 0, 0),
                  child: Row(
                    children: [
                      Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            colorFilter: ColorFilter.mode(
                              Color(0xffCA1212),
                              BlendMode.srcATop,
                            ),
                            image: AssetImage(IconStyle.dicountIcon()),
                          ),
                        ),
                        alignment: Alignment.bottomCenter,
                        child: Text(
                          "\$",
                          style: Fontstyle.dis2front(16, Colors.white),
                        ),
                      ),
                      SizedBox(width: 5),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(text: 'On', style: Fontstyle.disFront(18)),
                            TextSpan(
                              text: " ${item.discountPercent}% ",
                              style: Fontstyle.priceFront(24),
                            ),
                            TextSpan(
                              text: ' discount save',
                              style: Fontstyle.disFront(18),
                            ),
                            // itemQuantity == 0
                            //     ? TextSpan(
                            //         text: '  Sold Out',
                            //         style: Fontstyle.priceFront(22))
                            //     :
                            TextSpan(
                              text:
                                  '  ${originalPrice.value - discountPrice.value}\$',
                              style: Fontstyle.priceFront(24),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : SizedBox.shrink(),
        Obx(
          () => Row(
            children: [
              if (itemQuantity > 0) ...[
                Text(' Hurry up,', style: Fontstyle.priceFront(22)),
                Text(' only ', style: Fontstyle.disFront(22)),
                Text(itemQuantity.toString(), style: Fontstyle.priceFront(26)),
                Text(' Left  ', style: Fontstyle.disFront(22)),
                Image.asset(
                  IconStyle.itemHurryUpIcon(), // Assuming this returns a String asset path

                  scale: 14,
                ),
              ] else ...[
                Image.asset(IconStyle.itemNoitemIcon(), scale: 17),
                Text(
                  ' Sorry, not available',
                  style: Fontstyle.priceFront(
                    22,
                  ), // Assuming this returns a TextStyle
                ),
              ],
            ],
          ),
        ),

        // Text(itemQuantity.toString()),
        SizedBox(height: 8),
        SizedBox(
          height: 40,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount: item.types!.keys.length,
            itemBuilder: (context, index) {
              /////////////////////////This is also Correct and more sucure but cost time/////////////////////////////////////////////
              // Map<String, List<String>> elementString = {};
              // Map<String, List<int>> elementInt = {};

              // int num = 1;

              // for (List i in sortedElement.values) {
              //   List<String> tempString = [];
              //   List<int> tempint = [];

              //   for (var j in i) {
              //     if (j is String) {
              //       tempString.add(j);
              //     } else if (j is int) {
              //       tempint.add(j);
              //     }
              //   }

              //   elementString['type$num'] = tempString;
              //   elementInt['type$num'] = tempint;
              //   num++;
              // }

              // // print(
              // //     "this is keyStrint: ${elementString.keys} and valusString: ${elementString.values}");
              // // print(
              // //     "this is keyInt: ${elementInt.keys} and valusInt: ${elementInt.values}");
              // //print(elementString);
              // //print(elementint);

              // final toList = elementString.values.elementAt(index);
              /////////////////////////This is also Correct and more sucure but cost time/////////////////////////////////////////////
              List<String> itemValueStringList = [];
              List<int> itemValueIntList = [];
              final itemValueList = item.typesList.elementAt(index).value;
              //String ItemKeyList = sortedElement.keys.elementAt(index);
              String ItemKeyList = item.typesList.elementAt(index).key;
              //selectedItemtype = ItemKeyList.obs;

              //print(listValue);
              //int listLengh
              for (var i in itemValueList) {
                //print(listValue[i]);
                if (i is String) {
                  itemValueStringList.add(i);
                } else if (i is int) {
                  itemValueIntList.add(i);
                }
              }

              // bool num = true;
              // if (num == true) {
              //   print(itemValueStringList);

              //   num = false;
              // }
              // print(num);
              // } else {
              //   print("Num is: $num");
              // }

              //print(itemValueStringList);
              //print(itemValueStringList[0]);

              return Padding(
                padding: const EdgeInsets.all(2),
                child: InkWell(
                  onTap: () {
                    colorFor.value = index;
                    originalPrice.value = itemValueIntList[0];
                    selectedItemtype.value = ItemKeyList;
                    type1String.value = itemValueStringList;

                    final int newQuantity = itemValueIntList[1];

                    if (newQuantity <= 0) {
                      // Case 1: Item is out of stock / quantity is 0
                      itemQuantity.value = 0;
                      discountPrice.value =
                          (itemValueIntList[0] *
                                  (1 - item.discountPercent! / 100))
                              .round();
                      0; // <--- The crucial missing line! Reset discount price.
                    } else {
                      itemQuantity.value = newQuantity;

                      // Calculate the discount price
                      int discountPriceC =
                          (itemValueIntList[0] *
                                  (1 - item.discountPercent! / 100))
                              .round();

                      discountPrice.value = discountPriceC;
                    }

                    // print(itemQuantity);
                    // print(discountPrice);
                    // print(originalPrice);

                    bcagx.selectedItem = CartItemModel(
                      name: item.name,
                      brandName: item.bardname!,
                      image: item.image!.first,
                      originalquantity: itemQuantity.value,
                      selectedquantity: 1,
                      originalPrice: originalPrice.value,
                      discountPrice: discountPrice.value,
                      selectedPrice: 0,
                      type: selectedItemtype.value,
                      selectedItemtypeString: type1String,
                      productPath: widget.productPath,
                      abalityStatus: 'ok',
                    );
                  },
                  child: Obx(
                    () => Container(
                      padding: EdgeInsets.all(8),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          //color: Colors.black38,
                          color: index == colorFor.value
                              ? Color(0xffCA1212)
                              : Colors.black38,
                          width: 2.0,
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: Text(
                        overflow: TextOverflow.ellipsis,
                        // itemValueStringList.join(' ⋮ '),
                        itemValueStringList.isNotEmpty
                            ? itemValueStringList.join(' ● ')
                            : 'Default',
                        textAlign: TextAlign.center,
                        style: Fontstyle.dis2front(
                          14,
                          index == colorFor.value
                              ? Color(0xffCA1212)
                              : Colors.black,
                        ),
                        // style: TextStyle(
                        //   fontSize: 14,
                        //   fontWeight: FontWeight.bold,
                        //   color: index == colorFor.value
                        //       ? Color(0xffCA1212)
                        //       : Colors.black,
                        // ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
