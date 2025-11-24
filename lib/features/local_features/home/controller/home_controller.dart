import 'dart:core';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/state_manager.dart';
import 'package:sonare/features/golobal_features/model/video_model.dart';
import 'package:sonare/features/local_features/products/model/product_model.dart';

class HomeController extends GetxController {
  late VideoModel videoUrl;
  List<ProductModel> iemItemList = <ProductModel>[];
  List<ProductModel> headphoneItemList = <ProductModel>[];
  List<ProductModel> potableDACNAMPItemList = <ProductModel>[];

  Future featchHomePageData() async {
    try {
      iemItemList.clear();
      headphoneItemList.clear();
      potableDACNAMPItemList.clear();

      await fetchProductData("IEM");
      await fetchProductData("Headphone");
      await fetchProductData("potableDac");
    } finally {}
  }

  Future fetchProductData(String productPath) async {
    try {
      //----------Get the data and store it in 'collectionRef' then 'querySnapshot'----------//

      final collectionRef = FirebaseFirestore.instance
          .collection(productPath)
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

          if (productPath == 'IEM') {
            iemItemList.assignAll(activeProducts);
          } else if (productPath == 'Headphone') {
            headphoneItemList.assignAll(activeProducts);
          } else if (productPath == 'potableDac') {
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

  Future fetchVideoUrl() async {
    final docSnapshot = await FirebaseFirestore.instance
        .collection('video')
        .doc('homePageHeader')
        .get();

    if (!docSnapshot.exists) {
      throw Exception("Video document not found");
    }

    // Parse data into your model
    videoUrl = VideoModel.fromJson(docSnapshot.data()!);
  }
}
