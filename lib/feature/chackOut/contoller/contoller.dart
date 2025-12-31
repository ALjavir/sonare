import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:sonare/feature/cart/cart_Contoller/addItemCartGetX.dart';
import 'package:sonare/feature/cart/model/cartItemModel.dart';
import 'package:sonare/feature/chackOut/model/fareModel.dart';
import 'package:sonare/feature/customer/controller/user_info_controller.dart';
import 'package:sonare/feature/home/page/homePage.dart';
import 'package:sonare/feature/order/model/orderModel.dart';

import 'package:sonare/global/conroller/productDataFachingGetX.dart';
import 'package:sonare/global/widget/errors/Widget_Snakbar.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class CahckOutContoller extends GetxController {
  final userInfoController = Get.put(UserInfoController());

  String getOrderID() {
    final userName = userInfoController.loadedUserInfo.name;
    if (userName.isEmpty) {
      return '#ANON${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';
    }
    final now = DateTime.now();
    return '#${userName.substring(0, 2).toUpperCase()}${now.millisecondsSinceEpoch.toString().substring(8)}';
  }

  final cigx = Get.put(Additemcartgetx());

  List<CartItemModel> finalOrderItems = <CartItemModel>[];
  int totalOrderPrice = 0;

  setFinalChackOutItems() {
    finalOrderItems.clear();
    totalOrderPrice = 0;

    for (var item in cigx.cartItems) {
      if (item.originalquantity > 0) {
        finalOrderItems.add(item);

        if (item.selectedPrice != 0) {
          totalOrderPrice += item.selectedPrice;
        } else if (item.discountPrice != 0) {
          totalOrderPrice += item.discountPrice;
          item.selectedPrice = item.discountPrice;
        } else {
          totalOrderPrice += item.originalPrice;
          item.selectedPrice = item.originalPrice;
        }
      }
    }
    print(cigx.cartItems.length);
    print(finalOrderItems.length);
  }

  final Rx<Faremodel?> fareData = Rx<Faremodel?>(null);

  Future<void> fetchFear() async {
    try {
      DocumentReference docRef = FirebaseFirestore.instance
          .collection('fare')
          .doc('fare');

      DocumentSnapshot snapshot = await docRef.get();

      if (snapshot.exists) {
        final data = snapshot.data() as Map<String, dynamic>;

        final fetchedFareModel = Faremodel.fromMap(data);

        fareData.value = fetchedFareModel;
        print('Fare Data Fetched: ${fetchedFareModel.inSideDhaka}');
      } else {
        print('Error: Fare document does not exist.');
        fareData.value = null;
      }
    } catch (e) {}
  }

  final firestore = FirebaseFirestore.instance;

  Future<void> saveOrderIndataBase(
    Ordermodel order,
    BuildContext context,
  ) async {
    try {
      await firestore.collection("orders").doc(order.uid).set(order.toJson());

      cigx.placeTheOrder(true);

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            backgroundColor: Colors.white,
            title: Text(
              "Success!",
              style: Fontstyle.thumbnile(26, Colors.green, FontWeight.bold),
            ),
            content: Text(
              "Your order has been placed successfully. You can see this in the order history at home page",
              style: Fontstyle.disFront(18),
            ),
            actions: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 2,
                      spreadRadius: 1,
                      offset: const Offset(0, 0),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextButton.icon(
                  onPressed: () async {
                    final pdfgx = Get.put(Productdatafachinggetx());
                    await pdfgx.callfetchAllIemData();
                    cigx.cartItems.clear();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Homepage()),
                    );
                  },
                  iconAlignment: IconAlignment.end,
                  icon: Image.asset(IconStyle.rightIcon(), scale: 18),
                  label: Text(
                    "OK",
                    style: Fontstyle.thumbnile(
                      20,
                      Colors.black,
                      FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      );

      // await pdfgx.callfetchAllIemData();
      //             Navigator.pushReplacement(
      //               context,
      //               MaterialPageRoute(builder: (context) => Homepage()),
      //             );
    } catch (error) {
      print("Failed to save data: $error");
      // Show an error message
      showMySnackBar(
        context,
        title: "Error!",
        subtitle: "Failed to place order. Please try again.",
        iconName: IconStyle.worningIcon(),
        color1: Colors.red,
        color2: Colors.white,
      );
    }
  }
}
