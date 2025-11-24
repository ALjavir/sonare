import 'package:get/get.dart';

class ProductController extends GetxController {
  int type1OriginalPrice = 0;
  int type1DiscountPrice = 0;
  int type1Quantity = 0;
  List<String> type1String = [];
  void getProductFirstTypeInfo(List<dynamic> type1, int discountPercent) {
    int type1Length = type1.length;

    type1OriginalPrice = type1[type1Length - 2];

    for (var i in type1) {
      if (i is String) {
        type1String.add(i);
      }
    }
    if (discountPercent == 0) {
      type1DiscountPrice = 0;
    } else {
      type1DiscountPrice = (type1OriginalPrice * (1 - discountPercent / 100))
          .round();
    }
  }
}
