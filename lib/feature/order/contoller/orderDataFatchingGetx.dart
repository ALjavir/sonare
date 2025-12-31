import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import 'package:get/instance_manager.dart';
import 'package:sonare/feature/customer/controller/user_info_controller.dart';
import 'package:sonare/feature/order/model/orderModel.dart';

final userInfoController = Get.put(UserInfoController());

class Orderdatafatchinggetx extends GetxController {
  String? currentUserId = userInfoController.loadedUserInfo.uid;

  Future<List<Ordermodel>> orderdata() async {
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('orders')
          .where('uid', isEqualTo: currentUserId)
          .orderBy('date', descending: true)
          .get();

      final ordersList = querySnapshot.docs.map((doc) {
        return Ordermodel.fromJson(doc.data());
      }).toList();

      return ordersList;
    } catch (e) {
      print("Error fetching order data: $e");
      return [];
    }
  }
}
