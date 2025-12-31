import 'package:get/get.dart';
import 'package:sonare/feature/product/model/productModel.dart';

class Mainpageproductgetxfun extends GetxController {
  RxMap<int, int> discountlPrices = <int, int>{}.obs;
  RxMap<int, int> originalPrice = <int, int>{}.obs;
  //RxMap<int, int> type1OriginalPrice = <int, int>{}.obs;
  //RxMap<int, List<String>> type1String = <int, List<String>>{}.obs;
  //RxMap<int, int> type1Quantity = <int, int>{}.obs;
  RxMap<int, bool> soldOutIndicator = <int, bool>{}.obs;

  //----------Function for Price and soldout analysis----------//
  priceAndSoldOutFun(productModel item, int index) {
    //----------Finding the index of price and quantity----------//

    for (var i in item.typesList) {
      int findIndex = i.value.toList().length;
      int quantity = i.value[findIndex - 1];
      int normalPrice = i.value[findIndex - 2];
      int priceWithDiscount = (normalPrice * (1 - item.discountPercent! / 100))
          .round();
      //print('typeNo: $typeN0, quantity: $quantity,  normalPrice: $normalPrice');

      //----------Finding the type1 originalprice useing 'quantity'
      // if->0{Sold out} else{originalprice} ----------//
      // if (typeN0 == 1) {
      //   type1OriginalPrice[index] = normalPrice;

      //   List<String> tempListString = [];
      //   for (var k in i.value) {
      //     if (k is String) {
      //       tempListString.add(k);
      //       // print("This is where the problem is.......................");
      //       // print(k);
      //     }
      //   }
      //   type1String[index] = tempListString;

      //   if (quantity == 0) {
      //     type1Quantity[index] = 0;
      //   } else {
      //     type1Quantity[index] = quantity;
      //   }
      // }

      //----------itarate untill the last list and find its originalPrice and discountPrice
      //using 'quantity' also find 'soldOutIndicator'----------//
      if (quantity != 0) {
        discountlPrices[index] = priceWithDiscount;
        originalPrice[index] = normalPrice;
        soldOutIndicator[index] = false;
        break;
      } else {
        discountlPrices[index] = priceWithDiscount;
        originalPrice[index] = normalPrice;
        soldOutIndicator[index] = true;
      }
    }
  }
}
