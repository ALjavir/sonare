import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:sonare/navigation/routes/routes_controller.dart';
import 'package:sonare/theme/style/font.dart';
import 'package:sonare/theme/style/icon.dart';

class BottomNavbar extends StatefulWidget {
  const BottomNavbar({super.key});

  @override
  State<BottomNavbar> createState() => _BottomNavbarState();
}

class _BottomNavbarState extends State<BottomNavbar> {
  final routesController = Get.put(RoutesController());
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // blur strength
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              color: Colors.black26,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white),
            ),
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    //  Get.to(() => Customermain());
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(IconStyle.nameIcon(), scale: 13),
                      Text(
                        "Account",
                        style: Fontstyle.dis2front(16, Colors.white),
                      ),
                    ],
                  ),
                ),
                Container(color: Colors.white, height: 60, width: 2),
                GestureDetector(
                  onTap: () {
                    // Get.to(() => Ordermain());
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(IconStyle.CartIcon(), scale: 13),
                      Text(
                        "Orders",
                        style: Fontstyle.dis2front(16, Colors.white),
                      ),
                    ],
                  ),
                ),
                Container(color: Colors.white, height: 60, width: 2),
                GestureDetector(
                  onTap: () {},
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(IconStyle.settingIcon(), scale: 13),
                      Text(
                        "Setting",
                        style: Fontstyle.dis2front(16, Colors.white),
                      ),
                    ],
                  ),
                ),
                Container(color: Colors.white, height: 60, width: 2),
                GestureDetector(
                  onTap: () {},
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(IconStyle.infoIcon(), scale: 13),
                      Text(
                        "Info",
                        style: Fontstyle.dis2front(16, Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
