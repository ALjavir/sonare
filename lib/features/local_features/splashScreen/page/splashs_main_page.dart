import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/features/golobal_features/widget/loading/loading.dart';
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
  //Productdatafachinggetx pdfgx = Productdatafachinggetx();
  final homeController = Get.put(HomeController());

  final routesController = Get.put(RoutesController());
  final splashController = Get.put(SplashController());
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
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("lib/assets/images/s1.jpg"),
            fit: BoxFit.cover,
            opacity: 1,
          ),
        ),
        foregroundDecoration: BoxDecoration(),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black26,
            image: DecorationImage(
              image: AssetImage("lib/assets/images/bg (2).gif"),
              opacity: 0.2,
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(child: SonareTextStyle()),
              Obx(() {
                final user = splashController.user.value;
                if (splashController.isLoading.value) {
                  return const Loading();
                } else if (user == null) {
                  return Column(
                    spacing: 2,
                    children: [
                      SignUpButton(routesController: routesController),
                      Text("or", style: Fontstyle.ssFront(22, 1.0)),
                      SignInButton(routesController: routesController),
                    ],
                  );
                } else {
                  Timer(const Duration(seconds: 3), () async {
                    await homeController.featchHomePageData();
                    routesController.home();

                    // if (mounted) {
                    //   Navigator.pushReplacement(
                    //     context,
                    //     MaterialPageRoute(builder: (context) => Homepage()),
                    //   );
                    // }
                  });
                }

                return SizedBox.shrink();
              }),

              BottomPartText(),
            ],
          ),
        ),
      ),
    );
  }
}
