import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:sonare/theme/style/font.dart';

class AppbarStyle1 extends StatefulWidget implements PreferredSizeWidget {
  final Widget? leading;

  const AppbarStyle1({super.key, this.leading});

  @override
  State<AppbarStyle1> createState() => _AppbarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _AppbarState extends State<AppbarStyle1> {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 50,
          sigmaY: 50,
          tileMode: TileMode.mirror,
        ),
        child: AppBar(
          forceMaterialTransparency: true,
          centerTitle: true,
          title: Text(
            "Sonaré",
            textAlign: TextAlign.center,
            style: Fontstyle.appbarFont(30, Colors.black),
          ),
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    spreadRadius: 1,
                    offset: const Offset(0, 0),
                  ),
                ],
                borderRadius: BorderRadius.circular(12),
              ),
              child: widget.leading,
            ),
          ),
          actions: [
            //    Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: Obx(
            //     () => InkWell(
            //       onTap: () async {
            //         Get.dialog(Center(child: Loading()));

            //         await bcagx.placeTheOrder(false);

            //         Get.back();

            //         Get.to(() => CartpageMain(cartItemsChecked: bcagx.cartItems));
            //       },
            //       child: bcagx.cartItems.isEmpty
            //           ? Image.asset(IconStyle.CartEmtyIcon(), scale: 16)
            //           : Stack(
            //               alignment: Alignment.center,
            //               children: [
            //                 Image.asset(
            //                   IconStyle.CartFinalIcon(),
            //                   scale: 16,
            //                   color: Color(0xffCA1212),
            //                 ),
            //                 Text(
            //                   "${bcagx.cartItems.length}  ".toString(),
            //                   style: Fontstyle.dis2front(18, Colors.white),
            //                 ),
            //               ],
            //             ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
