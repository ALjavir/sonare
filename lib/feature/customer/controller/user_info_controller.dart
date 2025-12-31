import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:sonare/global/model/customerModel.dart';

class UserInfoController extends GetxController {
  final FirebaseAuth fireAuth = FirebaseAuth.instance;
  final FirebaseFirestore fireStore = FirebaseFirestore.instance;

  Customermodel loadedUserInfo = Customermodel(
    uid: '',
    address: '',
    email: '',
    password: '',
    name: '',
    division: '',
    phone: 0,
  );

  Future<Customermodel?> getUserInfo() async {
    try {
      final user = fireAuth.currentUser;

      // if (user == null) {
      //   print("⚠️ No user is currently signed in.");

      //   return null;
      // }

      final doc = await fireStore.collection('customers').doc(user!.uid).get();

      if (doc.exists) {
        return Customermodel.fromMap(doc.data()!);
      }
    } catch (e) {
      print("Error fetching user info: $e");
      return null;
    }
    return null;
  }

  void loadUser() async {
    final userInfo = await getUserInfo();
    if (userInfo != null) {
      loadedUserInfo.uid = userInfo.uid;
      loadedUserInfo.name = userInfo.name;
      loadedUserInfo.email = userInfo.email;
      loadedUserInfo.password = userInfo.password;
      loadedUserInfo.address = userInfo.address;
      loadedUserInfo.phone = userInfo.phone;
      loadedUserInfo.division = userInfo.division;
    }
  }
}
