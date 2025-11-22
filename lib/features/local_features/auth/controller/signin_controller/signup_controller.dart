import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/features/golobal_features/widget/error/error_snackbar.dart';
import 'package:sonare/features/local_features/auth/controller/signin_controller/signin_controller.dart';
import 'package:sonare/features/local_features/auth/model/signup_model/signup_model.dart';
import 'package:sonare/navigation/routes/routes_controller.dart';
import 'package:sonare/theme/style/font.dart';
import 'package:sonare/theme/style/icon.dart';

class SignupController extends GetxController {
  final routesController = Get.put(RoutesController());
  final FirebaseAuth fireAuth = FirebaseAuth.instance;
  final FirebaseFirestore fireStore = FirebaseFirestore.instance;

  //RxBool isLoading = false.obs;
  Future<void> signUp(SignupModel signupmodel, context) async {
    try {
      // Create user in Firebase Auth but don't save to Firestore yet
      final cred = await fireAuth.createUserWithEmailAndPassword(
        email: signupmodel.email,
        password: signupmodel.password,
      );

      verificationShowDialog(
        context: context,
        user: signupmodel,
        curentUser: cred.user!,
      );
    } on FirebaseAuthException catch (e) {
      errorSnackBar(
        context,
        title: 'Error',
        subtitle: e.toString(),
        iconName: IconStyle.worningIcon(),
        color1: Colors.red,
        color2: Colors.white,
      );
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
  }

  Future<void> verificationShowDialog({
    required BuildContext context,
    required SignupModel user,
    required User curentUser,
  }) async {
    final RxInt countdown = 30.obs;
    Timer? resendCountdownTimer;
    Timer? verificationCheckTimer;

    // Start resend  timer
    void startResendTimer() {
      resendCountdownTimer?.cancel();
      countdown.value = 30;
      resendCountdownTimer = Timer.periodic(const Duration(seconds: 1), (
        timer,
      ) {
        if (countdown.value > 0) {
          countdown.value--;
        } else {
          timer.cancel();
        }
      });
    }

    // Start verification check loop
    Future<void> startVerificationCheck() async {
      try {
        verificationCheckTimer = Timer.periodic(const Duration(seconds: 3), (
          _,
        ) async {
          await curentUser.reload();
          final refreshedUser = FirebaseAuth.instance.currentUser;
          if (refreshedUser != null && refreshedUser.emailVerified) {
            await FirebaseFirestore.instance
                .collection('customers')
                .doc(refreshedUser.uid)
                .set(user.copyWith(uid: refreshedUser.uid).toJson());

            verificationCheckTimer?.cancel();
            resendCountdownTimer?.cancel();

            if (context.mounted) {
              Navigator.of(context).pop();
              routesController.splashS();
            }
          }
        });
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
    }

    // First email
    await curentUser.sendEmailVerification();
    startResendTimer();
    startVerificationCheck();

    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: Colors.black87,
          title: Text(
            'Email Verification',
            style: Fontstyle.txtfieldFront(22, Colors.white),
          ),
          content: Text(
            'A verification link was sent to ${curentUser.email}. '
            'Please check your inbox or spam folder.',
            style: Fontstyle.dis2front(14, Colors.white),
          ),
          actions: [
            // Resend button
            Obx(
              () => TextButton(
                onPressed: countdown.value > 0
                    ? null
                    : () async {
                        try {
                          await curentUser.reload();
                          startResendTimer();
                          final refreshedUser =
                              FirebaseAuth.instance.currentUser;
                          if (refreshedUser != null) {
                            await refreshedUser.sendEmailVerification();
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
                      },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Resend",
                      style: Fontstyle.txtfieldFront(
                        18,
                        countdown.value > 0 ? Colors.grey : Colors.red,
                      ),
                    ),
                    if (countdown.value > 0) ...[
                      const SizedBox(width: 6),
                      Text(
                        "(${countdown.value})",
                        style: Fontstyle.txtfieldFront(16, Colors.white),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // Cancel button
            TextButton(
              onPressed: () async {
                verificationCheckTimer?.cancel();
                resendCountdownTimer?.cancel();
                try {
                  await curentUser.delete();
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
                Navigator.of(context).pop();
              },
              child: Text(
                "Cancel",
                style: Fontstyle.txtfieldFront(18, Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}
