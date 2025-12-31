import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/feature/cart/cart_Contoller/addItemCartGetX.dart';
import 'package:sonare/feature/cart/pages/cartPage_main.dart';
import 'package:sonare/feature/customer/controller/user_info_controller.dart';
import 'package:sonare/feature/customer/page/customerMain.dart';
import 'package:sonare/feature/home/widget/home_Widget_grid.dart';
import 'package:sonare/feature/home/widget/home_Widget_top.dart';
import 'package:sonare/feature/home/widget/home_widget_productCatagory.dart';
import 'package:sonare/feature/order/page/orderMain.dart';
import 'package:sonare/feature/product/model/productModel.dart';
import 'package:sonare/feature/product/pages/productPage_main.dart';
import 'package:sonare/global/conroller/productDataFachingGetX.dart';
import 'package:sonare/global/widget/loading/loading.dart';
import 'package:sonare/global/widget/secrchWidget.dart';
import 'package:sonare/navigation/AppBar/AppBar.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final searchTxt = TextEditingController();
  Secrchwidget SecrchBar = Secrchwidget();

  final userInfoController = Get.put(UserInfoController());

  final pdfgx = Get.put(Productdatafachinggetx());
  final bcagx = Get.put(Additemcartgetx());

  @override
  Widget build(BuildContext context) {
    final user = userInfoController.fireAuth.currentUser;
    if (user != null) {
      userInfoController.loadUser();
    }

    List<List<productModel>> item = [
      pdfgx.iemItemList,
      pdfgx.headphoneItemList,
      pdfgx.potableDACNAMPItemList,
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: Appbar(
        leading: IconButton(
          onPressed: () async {
            //  await FirebaseAuth.instance.signOut();
          },
          icon: Image.asset(IconStyle.searchIcon(), scale: 20),
        ),
        action: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Obx(
              () => InkWell(
                onTap: () async {
                  Get.dialog(Center(child: Loading()));

                  await bcagx.placeTheOrder(false);

                  Get.back();

                  Get.to(() => CartpageMain(cartItemsChecked: bcagx.cartItems));
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      IconStyle.CartFinalIcon(),
                      scale: 16,
                      color: Color(0xffCA1212),
                    ),
                    bcagx.cartItems.isEmpty
                        ? SizedBox.shrink()
                        : Text(
                            "${bcagx.cartItems.length}  ".toString(),
                            style: Fontstyle.dis2front(18, Colors.white),
                          ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      // drawer: Appdrower(),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(top: 0),
        child: Column(
          spacing: 20,
          children: [
            HomeWidgetTop(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () async {
                    await Get.to(
                      () => ProductpageMain(
                        productPath: 'iemPath',
                        firstLatter: 'P',
                        backGroundImage: 'lib/assets/images/iemBack.jpg',
                        nextLeatters:
                            'recision, detail, and pure musicality — explore world-class IEMs built for true audiophiles',
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'F',
                            style: Fontstyle.thumbnile(
                              30,
                              Colors.black,
                              FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text:
                                "lagship Sound That Steals the Spotlight — Built to Shine in ",
                            style: Fontstyle.thumbnile(
                              20,
                              Colors.black45,
                              FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: ' In-Ear Monitors ',
                            style: Fontstyle.thumbnile(
                              20,
                              Color(0xffCA1212),
                              FontWeight.bold,
                            ),
                          ),
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Image.asset(
                              IconStyle.rightIcon(),
                              color: Color(0xffCA1212),
                              scale: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                HomeWidgetProductcatagory(ItemList: item[0], path: 'iemPath'),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () async {
                    await Get.to(
                      () => ProductpageMain(
                        productPath: 'HeadphonePath',
                        firstLatter: 'F',
                        backGroundImage: 'lib/assets/images/headPhoneBack.jpg',
                        nextLeatters:
                            'rom open-back spaciousness to closed-back immersion — discover flagship headphones that redefine listening',
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'S',
                            style: Fontstyle.thumbnile(
                              30,
                              Colors.black,
                              FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text:
                                "tep Into the Spotlight — With True Audiophile ",
                            style: Fontstyle.thumbnile(
                              20,
                              Colors.black45,
                              FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: ' Headphones ',
                            style: Fontstyle.thumbnile(
                              20,
                              Color(0xffCA1212),
                              FontWeight.bold,
                            ),
                          ),
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Image.asset(
                              IconStyle.rightIcon(),
                              color: Color(0xffCA1212),
                              scale: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                HomeWidgetProductcatagory(
                  ItemList: item[1],
                  path: 'HeadphonePath',
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () async {
                    await Get.to(
                      () => ProductpageMain(
                        productPath: 'potableDacPath',
                        firstLatter: 'U',
                        backGroundImage: 'lib/assets/images/dacBack.jpg',
                        nextLeatters:
                            'nleash the full potential of your gear with powerful, world-class DACs & Amps',
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'C',
                            style: Fontstyle.thumbnile(
                              30,
                              Colors.black,
                              FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text:
                                "arry the Spotlight — Studio-Quality Power in a ",
                            style: Fontstyle.thumbnile(
                              20,
                              Colors.black45,
                              FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: ' DAC & Amp ',
                            style: Fontstyle.thumbnile(
                              20,
                              Color(0xffCA1212),
                              FontWeight.bold,
                            ),
                          ),
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Image.asset(
                              IconStyle.rightIcon(),
                              color: Color(0xffCA1212),
                              scale: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                HomeWidgetProductcatagory(
                  ItemList: item[2],
                  path: 'potableDacPath',
                ),
              ],
            ),
            Column(
              spacing: 5,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'S',
                          style: Fontstyle.thumbnile(
                            30,
                            Colors.black,
                            FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text:
                              "tart Your Audio Journey — Flagship Sound That Steals the Spotlight. ",
                          style: Fontstyle.thumbnile(
                            20,
                            Colors.black45,
                            FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: 'All Eyes (and Ears) on You  ',
                          style: Fontstyle.thumbnile(
                            20,
                            Colors.black,
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                HomeWidgetGrid(),
              ],
            ),
            SizedBox(height: 80),
          ],
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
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
                      Get.to(() => Customermain());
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
                      Get.to(() => Ordermain());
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
      ),
    );
  }
}
