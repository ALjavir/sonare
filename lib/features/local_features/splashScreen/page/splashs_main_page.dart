import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/animation/loading/loading.dart';
import 'package:sonare/features/local_features/home/controller/home_controller.dart';
import 'package:sonare/features/local_features/splashScreen/controller/splashs_controller.dart';
import 'package:sonare/features/local_features/splashScreen/widget/bottom_part_text.dart';
import 'package:sonare/features/local_features/splashScreen/widget/sign_in_button.dart';
import 'package:sonare/features/local_features/splashScreen/widget/sign_up_button.dart';
import 'package:sonare/features/local_features/splashScreen/widget/sonare_text_style.dart';
import 'package:sonare/navigation/routes/routes_controller.dart';
import 'package:sonare/theme/style/font.dart';

class SplashsMainPage extends StatefulWidget {
  const SplashsMainPage({super.key});

  @override
  State<SplashsMainPage> createState() => _SplashsMainPage();
}

class _SplashsMainPage extends State<SplashsMainPage> {
  final homeController = Get.put(HomeController());
  final routesController = Get.put(RoutesController());
  final splashController = Get.put(SplashController());

  bool _timerStarted = false; // prevents multiple timers

  @override
  void initState() {
    super.initState();
    _initUserStatus();
  }

  Future<void> _initUserStatus() async {
    await splashController.checkUserStatus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        final isLoading = splashController.isLoading.value;
        final user = splashController.user.value;

        // Start timer only once, only when user is logged in
        if (!_timerStarted && !isLoading && user != null) {
          _timerStarted = true;

          WidgetsBinding.instance.addPostFrameCallback((_) {
            Timer(const Duration(seconds: 3), () async {
              await homeController.featchHomePageData();
              await homeController.fetchVideoUrl();
              routesController.home();
            });
          });
        }

        return Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("lib/assets/images/s1.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.black26,
                image: DecorationImage(
                  image: AssetImage("lib/assets/images/bg (2).gif"),
                  opacity: 0.2,
                  fit: BoxFit.cover,
                ),
              ),

              child: Container(
                color: Colors.black26,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(child: SonareTextStyle()),

                    isLoading
                        ? Loading()
                        : user == null
                        ? Column(
                            spacing: 2,
                            children: [
                              SignUpButton(routesController: routesController),
                              Text("or", style: Fontstyle.ssFront(22, 1.0)),
                              SignInButton(routesController: routesController),
                            ],
                          )
                        : const SizedBox(),

                    BottomPartText(),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
