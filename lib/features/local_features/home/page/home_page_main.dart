import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:sonare/navigation/appbar/appbar_style1.dart';
import 'package:sonare/features/golobal_features/widget/loading/loading.dart';
import 'package:sonare/features/local_features/home/page/home_page_body.dart';
import 'package:sonare/features/local_features/home/widget/home_page_header/header_main.dart';
import 'package:sonare/navigation/bottom_navbar/bottom_navbar.dart';
import 'package:sonare/navigation/routes/routes_controller.dart';
import 'package:sonare/theme/style/font.dart';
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
      body: HomePageBody(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: BottomNavbar(),
    );
  }
}
