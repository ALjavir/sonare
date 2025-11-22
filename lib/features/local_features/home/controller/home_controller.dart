import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/state_manager.dart';
import 'package:sonare/features/local_features/products/model/product_model.dart';

class HomeController extends GetxController {
  List<ProductModel> iemItemList = <ProductModel>[];
  List<ProductModel> headphoneItemList = <ProductModel>[];
  List<ProductModel> potableDACNAMPItemList = <ProductModel>[];

  final Map<String, String> productPathDetail = {
    'iemPath': 'IEM',
    'HeadphonePath': 'Headphone',
    'potableDacPath': 'potableDac',
  };
  Future featchHomePageData() async {
    try {
      iemItemList.clear();
      headphoneItemList.clear();
      potableDACNAMPItemList.clear();

      await fetchProductData("iemPath");
      await fetchProductData("HeadphonePath");
      await fetchProductData("potableDacPath");
    } finally {}
  }

  Future fetchProductData(String productPath) async {
    try {
      //----------Get the data and store it in 'collectionRef' then 'querySnapshot'----------//

      final collectionRef = FirebaseFirestore.instance
          .collection(productPathDetail[productPath]!)
          .orderBy('createdAt', descending: true);
      final querySnapshot = await collectionRef.get();

      //----------Add all productModel of 'querySnapshot' into 'productList'----------//
      List<ProductModel> productList = querySnapshot.docs.map((doc) {
        final data = doc.data();
        return ProductModel.fromMap(data);
      }).toList();

      //----------Before finaly showing step of the list of the product/item checking
      //it's 'status' then store in 'modifyProductList'----------//

      for (var product in productList) {
        //print(product.name);

        if (product.status == true) {
          final activeProducts = productList
              .where((p) => p.status == true)
              .take(4);

          if (productPath == 'iemPath') {
            iemItemList.assignAll(activeProducts);
          } else if (productPath == 'HeadphonePath') {
            headphoneItemList.assignAll(activeProducts);
          } else if (productPath == 'potableDacPath') {
            potableDACNAMPItemList.assignAll(activeProducts);
          }
        }

        //return modifyProductList;
      }
    } catch (e) {
      print("Error fetching Product collection: $e");
      return [];
    }
  }
}
