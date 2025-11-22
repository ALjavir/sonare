import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:sonare/features/local_features/home/controller/home_controller.dart';
import 'package:sonare/features/local_features/home/widget/home_page_catagory/hom_page_catagory.dart';
import 'package:sonare/features/local_features/home/widget/home_page_containts/homepage_containts_body.dart';
import 'package:sonare/features/local_features/home/widget/home_page_containts/homepage_containts_header.dart';
import 'package:sonare/features/local_features/home/widget/home_page_header/header_main.dart';
import 'package:sonare/features/local_features/products/model/product_model.dart';
import 'package:sonare/theme/style/font.dart';

class HomePageBody extends StatefulWidget {
  const HomePageBody({super.key});

  @override
  State<HomePageBody> createState() => _HomePageBodyState();
}

class _HomePageBodyState extends State<HomePageBody> {
  final homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    List<List<ProductModel>> product = [
      homeController.iemItemList,
      homeController.headphoneItemList,
      homeController.potableDACNAMPItemList,
    ];
    List<List<String>> homePageContaintsHeader = [
      [
        'F',
        'lagship Sound That Steals the Spotlight — Built to Shine in',
        'In-Ear Monitors',
        'iemPath',
      ],
      [
        'S',
        'tep Into the Spotlight — With True Audiophile',
        'Headphones',
        'HeadphonePath',
      ],
      [
        'C',
        'arry the Spotlight — Studio-Quality Power in a',
        'DAC & Amp',
        'potableDacPath',
      ],
    ];
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            HeaderMain(),
            ListView.separated(
              separatorBuilder: (context, index) =>
                  Divider(color: Colors.white, height: 20),
              shrinkWrap: true,
              physics: ScrollPhysics(),
              itemCount: homePageContaintsHeader.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    HomePageContaintsHeader(
                      headText: homePageContaintsHeader[index][0],
                      bodyText: homePageContaintsHeader[index][1],
                      linkText: homePageContaintsHeader[index][2],
                      catagoryPath: homePageContaintsHeader[index][3],
                    ),
                    HomepageContaintsBody(
                      productList: product[index],
                      path: 'path',
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 40),
            Column(
              spacing: 15,
              children: [
                Text(
                  "Catagories",
                  style: Fontstyle.thumbnile(
                    26,
                    Color(0xffCA1212),
                    FontWeight.bold,
                  ),
                ),
                HomPageCatagory(),
              ],
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
