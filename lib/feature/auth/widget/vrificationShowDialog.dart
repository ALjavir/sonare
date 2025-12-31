import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/feature/auth/page/Splash_page.dart';
import 'package:sonare/global/model/customerModel.dart';
import 'package:sonare/global/widget/errors/Widget_Snakbar.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

Future<void> VerificationShowDialog({
  required BuildContext context,
  required Customermodel customer,
  required User user,
}) async {
  final RxInt countdown = 30.obs;
  Timer? resendCountdownTimer;
  Timer? verificationCheckTimer;

  // Start resend  timer
  void startResendTimer() {
    resendCountdownTimer?.cancel();
    countdown.value = 30;
    resendCountdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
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
        await user.reload();
        final refreshedUser = FirebaseAuth.instance.currentUser;
        if (refreshedUser != null && refreshedUser.emailVerified) {
          await FirebaseFirestore.instance
              .collection('customers')
              .doc(refreshedUser.uid)
              .set(customer.copyWith(uid: refreshedUser.uid).toJson());

          verificationCheckTimer?.cancel();
          resendCountdownTimer?.cancel();

          if (context.mounted) {
            Navigator.of(context).pop();
            Get.offAll(() => SpleshS());
          }
        }
      });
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

  // First email
  await user.sendEmailVerification();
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
          'A verification link was sent to ${customer.email}. '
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
                        await user.reload();
                        startResendTimer();
                        final refreshedUser = FirebaseAuth.instance.currentUser;
                        if (refreshedUser != null) {
                          await refreshedUser.sendEmailVerification();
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
                await user.delete();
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
