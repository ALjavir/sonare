// ignore_for_file: use_build_context_synchronously

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/features/golobal_features/widget/error/error_snackbar.dart';
import 'package:sonare/features/local_features/auth/model/signin_model/signin_model.dart';
import 'package:sonare/navigation/routes/routes_controller.dart';
import 'package:sonare/theme/style/icon.dart';

class SigninController extends GetxController {
  Future<User?> signIn(
    SigninModel signinModel,
    BuildContext context,
    RoutesController routesController,
  ) async {
    try {
      final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: signinModel.email,
        password: signinModel.password,
      );

      if (cred.user != null) {
        routesController.splashS();
        // Get.offAll(() => SpleshS());
      }

      return cred.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        errorSnackBar(
          context,
          title: 'Error',
          subtitle: "No user found for that email",
          iconName: IconStyle.worningIcon(),
          color1: Colors.red,
          color2: Colors.white,
        );
      } else if (e.code == 'wrong-password') {
        errorSnackBar(
          context,
          title: 'Error',
          subtitle: "Wrong password provided for that user",
          iconName: IconStyle.worningIcon(),
          color1: Colors.red,
          color2: Colors.white,
        );
      } else if (e.code == 'invalid-email') {
        errorSnackBar(
          context,
          title: 'Error',
          subtitle: "Please, write a valid Email Address",
          iconName: IconStyle.worningIcon(),
          color1: Colors.red,
          color2: Colors.white,
        );
      }
    } catch (e) {
      errorSnackBar(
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
}
