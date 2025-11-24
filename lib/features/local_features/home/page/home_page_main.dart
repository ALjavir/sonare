import 'package:flutter/material.dart';

import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:sonare/navigation/appbar/appbar_style1.dart';
import 'package:sonare/features/local_features/home/page/home_page_body.dart';
import 'package:sonare/navigation/bottom_navbar/bottom_navbar.dart';
import 'package:sonare/navigation/routes/routes_controller.dart';
import 'package:sonare/theme/style/icon.dart';

class HomePageMain extends StatefulWidget {
  const HomePageMain({super.key});

  @override
  State<HomePageMain> createState() => _HomePageMainState();
}

class _HomePageMainState extends State<HomePageMain> {
  final routesController = Get.put(RoutesController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppbarStyle1(
        leading: IconButton(
          onPressed: () async {
            //  await FirebaseAuth.instance.signOut();
          },
          icon: Image.asset(IconStyle.searchIcon(), scale: 20),
        ),
      ),
      body: Stack(
        children: [
          // BlurHash(
          //   hash: "U6PZfSi_.AyE_3t7t7R**0o#DgR4_3R*D%xt",
          //   optimizationMode: BlurHashOptimizationMode.approximation,
          // ),
          HomePageBody(),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: BottomNavbar(),
    );
  }
}
