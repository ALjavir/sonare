import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sonare/feature/auth/page/Splash_page.dart';

import 'package:sonare/feature/auth/widget/vrificationShowDialog.dart';
import 'package:sonare/global/model/customerModel.dart';
import 'package:sonare/global/widget/errors/Widget_Snakbar.dart';
import 'package:sonare/style/icon.dart';

class AuthController extends GetxController {
  final FirebaseAuth fireAuth = FirebaseAuth.instance;
  final FirebaseFirestore fireStore = FirebaseFirestore.instance;

  //RxBool isLoading = false.obs;
  Future<void> signUp(Customermodel customer, context) async {
    try {
      // Create user in Firebase Auth but don't save to Firestore yet
      final cred = await fireAuth.createUserWithEmailAndPassword(
        email: customer.email,
        password: customer.password,
      );

      VerificationShowDialog(
        context: context,
        customer: customer,
        user: cred.user!,
      );
    } on FirebaseAuthException catch (e) {
      showMySnackBar(
        context,
        title: 'Error',
        subtitle: e.toString(),
        iconName: IconStyle.worningIcon(),
        color1: Colors.red,
        color2: Colors.white,
      );
    } catch (e) {
      showMySnackBar(
        context,
        title: 'Error',
        subtitle: e.toString(),
        iconName: IconStyle.worningIcon(),
        color1: Colors.red,
        color2: Colors.white,
      );
    }
  }

  Future<User?> signIn(
    String email,
    String password,
    BuildContext context,
  ) async {
    try {
      final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (cred.user != null) {
        Get.offAll(() => SpleshS());
      }

      return cred.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        showMySnackBar(
          context,
          title: 'Error',
          subtitle: "No user found for that email",
          iconName: IconStyle.worningIcon(),
          color1: Colors.red,
          color2: Colors.white,
        );
      } else if (e.code == 'wrong-password') {
        showMySnackBar(
          context,
          title: 'Error',
          subtitle: "Wrong password provided for that user",
          iconName: IconStyle.worningIcon(),
          color1: Colors.red,
          color2: Colors.white,
        );
      } else if (e.code == 'invalid-email') {
        showMySnackBar(
          context,
          title: 'Error',
          subtitle: "Please, write a valid Email Address",
          iconName: IconStyle.worningIcon(),
          color1: Colors.red,
          color2: Colors.white,
        );
      }
    } catch (e) {
      showMySnackBar(
        context,
        title: 'Error',
        subtitle: e.toString(),
        iconName: IconStyle.worningIcon(),
        color1: Colors.red,
        color2: Colors.white,
      );
    }
    return null;
  }

  Future<void> signout() async {
    await fireAuth.signOut();
  }

  Future<void> resetpassword(String email) async {
    await fireAuth.sendPasswordResetEmail(email: email);
  }
}
