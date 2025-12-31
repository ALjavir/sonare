import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sonare/feature/product/model/productModel.dart';

class Productdatafachinggetx extends GetxController {
  List<productModel> iemItemList = <productModel>[];
  List<productModel> headphoneItemList = <productModel>[];
  List<productModel> potableDACNAMPItemList = <productModel>[];

  final Map<String, String> productPathDetail = {
    'iemPath': 'IEM',
    'HeadphonePath': 'Headphone',
    'potableDacPath': 'potableDac',
  };

  //----------Fetch the iem data from data base----------//
  Future<List<productModel>> fetchAllIemData(
    String productPath,
    String sortBy,
  ) async {
    try {
      Query<Map<String, dynamic>> collectionRef = FirebaseFirestore.instance
          .collection(productPathDetail[productPath]!);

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
      List<productModel> productList = allDocs.map((doc) {
        final data = doc.data();
        return productModel.fromMap(data);
      }).toList();

      // ✅ Filter by status
      List<productModel> modifyProductList = [];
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

  Future callfetchAllIemData() async {
    try {
      iemItemList.clear();
      headphoneItemList.clear();
      potableDACNAMPItemList.clear();

      await fetchhomeIemData("iemPath");
      await fetchhomeIemData("HeadphonePath");
      await fetchhomeIemData("potableDacPath");
    } finally {}
  }

  Future fetchhomeIemData(String productPath) async {
    try {
      //----------Get the data and store it in 'collectionRef' then 'querySnapshot'----------//

      final collectionRef = FirebaseFirestore.instance
          .collection(productPathDetail[productPath]!)
          .orderBy('createdAt', descending: true);
      final querySnapshot = await collectionRef.get();

      //----------Add all productModel of 'querySnapshot' into 'productList'----------//
      List<productModel> productList = querySnapshot.docs.map((doc) {
        final data = doc.data();
        return productModel.fromMap(data);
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
