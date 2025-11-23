import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:sonare/features/local_features/products/model/product_model.dart';

class ProductSmartPriceController extends GetxController {
  RxMap<int, int> discountlPrices = <int, int>{}.obs;
  RxMap<int, int> originalPrice = <int, int>{}.obs;

  RxMap<int, bool> soldOutIndicator = <int, bool>{}.obs;

  //----------Function for Price and soldout analysis----------//
  void priceAndSoldOutFun(ProductModel item, int index) {
    //----------Finding the index of price and quantity----------//

    for (var i in item.typesList) {
      int findIndex = i.value.toList().length;
      int quantity = i.value[findIndex - 1];
      int normalPrice = i.value[findIndex - 2];
      int priceWithDiscount = (normalPrice * (1 - item.discountPercent! / 100))
          .round();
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
