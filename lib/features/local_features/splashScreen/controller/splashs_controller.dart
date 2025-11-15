import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:sonare/features/golobal_features/widget/error/error_snackbar.dart';
import 'package:sonare/features/local_features/user/model/user_model.dart';
import 'package:sonare/theme/style/icon.dart';

class SplashController extends GetxController {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Rx<UserModel?> user = Rx<UserModel?>(null);

  var isLoading = false.obs;

  User? get currentUser => auth.currentUser;

  Future<void> checkUserStatus() async {
    try {
      isLoading.value = true;

      if (currentUser == null) {
        user.value = null;
        return;
      }

      final doc = await firestore
          .collection('customers')
          .doc(currentUser!.uid)
          .get();

      if (!doc.exists) {
        await currentUser!.delete();
        user.value = null;
        return;
      }

      final data = doc.data()!;
      user.value = UserModel.fromJson(data)..uid = currentUser!.uid;
    } catch (e) {
      print("❌ Error checking user status: $e");
      Builder(
        builder: (context) {
          errorSnackBar(
            context,
            title: 'Sorry',
            e: e,
            iconName: IconStyle.worningIcon(),
            color1: Colors.red,
            color2: Colors.white,
          );
          return const SizedBox.shrink();
        },
      );
      user.value = null;
    } finally {
      isLoading.value = false;
    }
  }
}
