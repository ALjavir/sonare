import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/feature/product/model/productModel.dart';
import 'package:sonare/feature/product/pages/productPage_body.dart';
import 'package:sonare/global/conroller/productDataFachingGetX.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class HomeWidgetTop extends StatefulWidget {
  const HomeWidgetTop({super.key});

  @override
  State<HomeWidgetTop> createState() => _HomeWidgetTopState();
}

class _HomeWidgetTopState extends State<HomeWidgetTop> {
  final pdfgx = Get.put(Productdatafachinggetx());

  // int _currentPage = 0;

  // late final PageController _pageController;
  // @override
  // void initState() {
  //   super.initState();
  //   _pageController = PageController();
  // }

  // @override
  // void dispose() {
  //   _pageController.dispose();

  //   super.dispose();
  // }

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
    List<productModel> item = [
      pdfgx.iemItemList[0],
      pdfgx.headphoneItemList[0],
      pdfgx.potableDACNAMPItemList[0],
    ];

    List<String> path = ['iemPath', 'HeadphonePath', 'potableDacPath'];

    return Column(
      children: [
        Container(
          height: 400,
          child: PageView.builder(
            controller: controller,
            physics: const ClampingScrollPhysics(),
            itemCount: item.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Transform.scale(
                  scale: 1.0 - (currentPageValue - index).abs() * 0.5,
                  child: Opacity(
                    opacity: 1.0 - (currentPageValue - index).abs() * 0.5,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Container(
                        padding: EdgeInsets.all(10),
                        height: double.maxFinite,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black45,
                              blurRadius: 4,
                              spreadRadius: 1,
                              offset: const Offset(0, 0),
                            ),
                          ],
                          image: DecorationImage(
                            colorFilter: ColorFilter.mode(
                              Colors.black45,
                              BlendMode.darken,
                            ),
                            image: AssetImage("lib/assets/images/s1.jpg"),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: "E",
                                    style: Fontstyle.thumbnile(
                                      50,
                                      Colors.white,
                                      FontWeight.normal,
                                    ),
                                  ),
                                  TextSpan(
                                    text:
                                        'xplore High-End Audio Compare, Discover, and Choose Your Ideal Sound Companion',
                                    style: Fontstyle.thumbnile(
                                      25,
                                      Colors.white,
                                      FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(30),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.white70,
                                    blurRadius: 8,
                                    spreadRadius: 1,
                                    offset: const Offset(0, 0),
                                  ),
                                ],
                              ),
                              child: IconButton(
                                onPressed: () {
                                  controller.nextPage(
                                    duration: const Duration(milliseconds: 400),
                                    curve: Curves.easeInOut,
                                  );
                                },
                                icon: Image.asset(
                                  IconStyle.rightIcon(),
                                  scale: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              } else {
                final prduct = item[index - 1];
                final route = path[index - 1];

                String headingTxt1 = '';

                if (index == 1) {
                  headingTxt1 =
                      "Immersive Detail, Portable Precision, and a True In-Ear Masterpiece.";
                } else if (index == 2) {
                  headingTxt1 =
                      "Expansive Soundstage, Unmatched Comfort, and Audiophile-Grade Performance.";
                } else if (index == 3) {
                  headingTxt1 =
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
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: CachedNetworkImage(
                                imageUrl: prduct.image![0],
                                fit: BoxFit.cover,
                                placeholder: (context, url) => const Center(
                                  child: CircularProgressIndicator(
                                    color: Color.fromRGBO(0, 0, 0, 0.541),
                                  ),
                                ),
                                errorWidget: (context, url, error) =>
                                    const Icon(
                                      Icons.broken_image,
                                      color: Colors.grey,
                                      size: 50,
                                    ),
                                imageBuilder: (context, imageProvider) =>
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(16),
                                        image: DecorationImage(
                                          image: imageProvider,
                                          fit: BoxFit.cover,
                                          colorFilter: const ColorFilter.mode(
                                            Colors.black26,
                                            BlendMode.darken,
                                          ),
                                        ),
                                      ),
                                    ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    prduct.name,
                                    style: Fontstyle.thumbnile(
                                      34,
                                      Colors.white,
                                      FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    headingTxt1,
                                    style: Fontstyle.thumbnile(
                                      22,
                                      Colors.white70,
                                      FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 80),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: InkWell(
                                onTap: () {
                                  Get.to(
                                    () => ProductpageBody(
                                      item: prduct,
                                      productPath: route,
                                    ),
                                  );
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  height: 50,
                                  width: 120,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white70,
                                        blurRadius: 4,
                                        spreadRadius: 1,
                                        offset: const Offset(0, 0),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Shop",
                                        style: Fontstyle.thumbnile(
                                          22,
                                          Colors.black,
                                          FontWeight.normal,
                                        ),
                                      ),
                                      Image.asset(
                                        IconStyle.rightIcon(),
                                        scale: 16,
                                        color: Colors.black,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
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
          children: List.generate(item.length + 1, (i) {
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
