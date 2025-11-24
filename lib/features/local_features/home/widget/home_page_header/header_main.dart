import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:sonare/features/local_features/home/controller/home_controller.dart';
import 'package:sonare/features/local_features/home/widget/home_page_header/header_product_button.dart';
import 'package:sonare/features/local_features/home/widget/home_page_header/header_product_imageshow.dart';
import 'package:sonare/features/local_features/home/widget/home_page_header/header_product_text.dart';
import 'package:sonare/features/local_features/home/widget/home_page_header/Myvideo_player.dart';
import 'package:sonare/features/local_features/products/model/product_model.dart';
import 'package:sonare/theme/style/font.dart';
import 'package:sonare/theme/style/icon.dart';

class HeaderMain extends StatefulWidget {
  const HeaderMain({super.key});

  @override
  State<HeaderMain> createState() => _HeaderMainState();
}

class _HeaderMainState extends State<HeaderMain> {
  final homeController = Get.put(HomeController());

  PageController controller = PageController();
  double currentPageValue = 0.0;

  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      setState(() {
        currentPageValue = controller.page ?? 0.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    List<ProductModel> product = [
      homeController.iemItemList[0],
      homeController.headphoneItemList[0],
      homeController.potableDACNAMPItemList[0],
    ];

    List<String> productPath = ['iemPath', 'HeadphonePath', 'potableDacPath'];
    return Column(
      children: [
        SizedBox(
          height: 400,
          child: PageView.builder(
            controller: controller,
            physics: const ClampingScrollPhysics(),
            itemCount: product.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Transform.scale(
                  scale: 1.0 - (currentPageValue - index).abs() * 0.5,
                  child: Opacity(
                    opacity: 1.0 - (currentPageValue - index).abs() * 0.5,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: MyvideoPlayer(homeController: homeController),
                      // Container(
                      //   height: double.maxFinite,
                      //   decoration: BoxDecoration(
                      //     borderRadius: BorderRadius.circular(12),
                      //     boxShadow: [
                      //       BoxShadow(
                      //         color: Colors.black45,
                      //         blurRadius: 4,
                      //         spreadRadius: 1,
                      //         offset: const Offset(0, 0),
                      //       ),
                      //     ],
                      //     image: DecorationImage(
                      //       // colorFilter: ColorFilter.mode(
                      //       //   Colors.black45,
                      //       //   BlendMode.darken,
                      //       // ),
                      //       image: AssetImage("lib/assets/images/s1.jpg"),
                      //       fit: BoxFit.cover,
                      //     ),
                      //   ),
                      //   child: Container(
                      //     padding: EdgeInsets.all(10),
                      //     decoration: BoxDecoration(
                      //       borderRadius: BorderRadius.circular(12),
                      //       //color: Colors.black26,
                      //       image: DecorationImage(
                      //         image: AssetImage("lib/assets/images/bg (2).gif"),
                      //         opacity: 0.3,
                      //         fit: BoxFit.cover,
                      //       ),
                      //     ),
                      //     child: Column(
                      //       crossAxisAlignment: CrossAxisAlignment.end,
                      //       mainAxisAlignment: MainAxisAlignment.end,
                      //       children: [
                      //         RichText(
                      //           text: TextSpan(
                      //             children: [
                      //               TextSpan(
                      //                 text: "L",
                      //                 style: Fontstyle.thumbnile(
                      //                   50,
                      //                   Colors.white,
                      //                   FontWeight.normal,
                      //                 ),
                      //               ),
                      //               TextSpan(
                      //                 text: 'uxury Sound. Engineered for You',
                      //                 style: Fontstyle.thumbnile(
                      //                   25,
                      //                   Colors.white,
                      //                   FontWeight.normal,
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //         ),
                      //         Container(
                      //           decoration: BoxDecoration(
                      //             color: Colors.white,
                      //             borderRadius: BorderRadius.circular(30),
                      //             boxShadow: [
                      //               BoxShadow(
                      //                 color: Colors.white70,
                      //                 blurRadius: 8,
                      //                 spreadRadius: 1,
                      //                 offset: const Offset(0, 0),
                      //               ),
                      //             ],
                      //           ),
                      //           child: IconButton(
                      //             onPressed: () {
                      //               controller.nextPage(
                      //                 duration: const Duration(
                      //                   milliseconds: 400,
                      //                 ),
                      //                 curve: Curves.easeInOut,
                      //               );
                      //             },
                      //             icon: Image.asset(
                      //               IconStyle.rightIcon(),
                      //               scale: 16,
                      //             ),
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                    ),
                  ),
                );
              } else {
                final prduct = product[index - 1];
                final route = productPath[index - 1];

                String subTitle = '';

                if (index == 1) {
                  subTitle =
                      "Immersive Detail, Portable Precision, and a True In-Ear Masterpiece.";
                } else if (index == 2) {
                  subTitle =
                      "Expansive Soundstage, Unmatched Comfort, and Audiophile-Grade Performance.";
                } else if (index == 3) {
                  subTitle =
                      "Pure Power, Pristine Conversion, and the Heart of Your Audio Chain.";
                }

                return Transform.scale(
                  scale: 1 - (currentPageValue - index).abs() * 0.5,
                  child: Opacity(
                    opacity: 1 - (currentPageValue - index).abs() * 0.5,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black45,
                              blurRadius: 4,
                              spreadRadius: 1,
                              offset: const Offset(0, 0),
                            ),
                          ],
                        ),
                        child: Stack(
                          alignment: AlignmentDirectional.bottomEnd,
                          children: [
                            HeaderProductImageshow(imageUrl: prduct.image![0]),
                            HeaderProductText(
                              productTitle: prduct.name,
                              productSubTitle: subTitle,
                            ),
                            HeaderProductButton(
                              productModel: prduct,
                              productPath: route,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }
            },
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(product.length + 1, (i) {
            final active = i == currentPageValue;
            //  print("Listview 1: $_currentPage1");
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: active ? 12 : 8,
              height: active ? 12 : 8,
              decoration: BoxDecoration(
                color: active ? Colors.black : Colors.grey.shade400,
                shape: BoxShape.circle,
              ),
            );
          }),
        ),
      ],
    );
  }
}
