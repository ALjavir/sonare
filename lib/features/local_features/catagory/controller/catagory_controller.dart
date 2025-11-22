import 'dart:core';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/state_manager.dart';
import 'package:sonare/features/local_features/catagory/model/catagory_model.dart';
import 'package:sonare/features/local_features/products/model/product_model.dart';
import 'package:sonare/theme/style/icon.dart';

class CatagoryController extends GetxController {
  List<List<String>> header = [
    [
      'P',
      'recision, detail, and pure musicality — explore world-class IEMs built for true audiophiles',
      'lib/assets/images/iemBack.jpg',
      'In Ear Monitors',
      IconStyle.iemIcon(),
    ],
    [
      'F',
      'rom open-back spaciousness to closed-back immersion — discover flagship headphones that redefine listening',
      'lib/assets/images/headPhoneBack.jpg',
      'Headphones',
      IconStyle.headphoneIcon(),
    ],
    [
      'U',
      'nleash the full potential of your gear with powerful, world-class DACs & Amps',
      'lib/assets/images/dacBack.jpg',
      'DAC & AMP',
      IconStyle.dacIcon(),
    ],
  ];

  Future<CatagoryModel?> fetchProductcatagory(String catagoryPath) async {
    final productList = await fetchProductData(catagoryPath, 'new to old');
    if (catagoryPath == "IEM") {
      return CatagoryModel(
        titleText: header[0][0],
        subTitleText: header[0][1],
        productList: productList,
        headerImage: header[0][2],
        catagoryPath: header[0][3],
        icon: header[0][4],
      );
    } else if (catagoryPath == "Headphone") {
      return CatagoryModel(
        titleText: header[1][0],
        subTitleText: header[1][1],
        productList: productList,
        headerImage: header[1][2],
        catagoryPath: header[1][3],
        icon: header[1][4],
      );
    } else if (catagoryPath == "potableDac") {
      return CatagoryModel(
        titleText: header[2][0],
        subTitleText: header[2][1],
        productList: productList,
        headerImage: header[2][2],
        catagoryPath: header[2][3],
        icon: header[2][4],
      );
    }

    throw Exception('Unsupported category: $catagoryPath');
  }

  Future<List<ProductModel>> fetchProductData(
    String productPath,
    String sortBy,
  ) async {
    try {
      Query<Map<String, dynamic>> collectionRef = FirebaseFirestore.instance
          .collection(productPath);

      // Firestore sorting for date-based filters
      if (sortBy == 'new to old') {
        collectionRef = collectionRef.orderBy('createdAt', descending: true);
      } else if (sortBy == 'old to new') {
        collectionRef = collectionRef.orderBy('createdAt', descending: false);
      }

      final querySnapshot = await collectionRef.get();
      List<QueryDocumentSnapshot<Map<String, dynamic>>> allDocs = querySnapshot
          .docs
          .toList(); // mutable copy

      final order = (sortBy).toLowerCase().trim();

      if (order == 'low to high' || order == 'high to low') {
        allDocs.sort((a, b) {
          final dataA = a.data();
          final dataB = b.data();

          final basePriceA = (dataA['basePrice'] ?? 0).toDouble();
          final discountA = (dataA['discountPercent'] ?? 0).toDouble();

          final basePriceB = (dataB['basePrice'] ?? 0).toDouble();
          final discountB = (dataB['discountPercent'] ?? 0).toDouble();

          final finalPriceA = basePriceA * (1 - discountA / 100);
          final finalPriceB = basePriceB * (1 - discountB / 100);

          return order == 'low to high'
              ? finalPriceA.compareTo(finalPriceB)
              : finalPriceB.compareTo(finalPriceA);
        });
      }

      // ✅ Build productList from sorted allDocs, not querySnapshot.docs
      List<ProductModel> productList = allDocs.map((doc) {
        final data = doc.data();
        return ProductModel.fromMap(data);
      }).toList();

      // ✅ Filter by status
      List<ProductModel> modifyProductList = [];
      for (var product in productList) {
        if (product.status == true) {
          modifyProductList.add(product);
        }
      }

      // This is the list your UI should use
      return modifyProductList;
    } catch (e) {
      print("Error fetching Product collection: $e");
      return [];
    }
  }
}
