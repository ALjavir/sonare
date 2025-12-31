import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:sonare/feature/product/product_Contoller/mainPageProductGetXFun.dart';
import 'package:sonare/feature/product/widgets/1_productPageMain_widget_FutureItemBuild.dart';
import 'package:sonare/feature/product/widgets/2_productPageMain_widget_FlotingAction.dart';
import 'package:sonare/global/conroller/productDataFachingGetX.dart';
import 'package:sonare/global/widget/secrchWidget.dart';
import 'package:sonare/navigation/AppBar/AppBar.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class ProductpageMain extends StatefulWidget {
  final String productPath;
  final String firstLatter;
  final String nextLeatters;
  final String backGroundImage;
  const ProductpageMain({
    super.key,
    required this.productPath,
    required this.firstLatter,
    required this.backGroundImage,
    required this.nextLeatters,
  });

  @override
  State<ProductpageMain> createState() => _ProductpageMainState();
}

class _ProductpageMainState extends State<ProductpageMain> {
  final searchTxt = TextEditingController();
  Secrchwidget SecrchBar = Secrchwidget();
  Productdatafachinggetx pdfgx = Productdatafachinggetx();
  //Mainpageproductgetxfun mppgf = Mainpageproductgetxfun();

  final mppgf = Get.put(Mainpageproductgetxfun());
  // final bremove = Get.put(Additemcartgetx());
  String sortOrder = 'new to old';

  @override
  Widget build(BuildContext context) {
    String productName = '';
    String productIcon = '';
    if (widget.productPath == 'iemPath') {
      productName = 'In Ear Monitors';
      productIcon = IconStyle.iemIcon();
    } else if (widget.productPath == 'HeadphonePath') {
      productName = 'Headphones';
      productIcon = IconStyle.headphoneIcon();
    } else if (widget.productPath == 'potableDacPath') {
      productName = 'DAC & AMP';
      productIcon = IconStyle.dacIcon();
    }
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: Appbar(
        leading: IconButton(
          icon: Image.asset(IconStyle.backIcon(), scale: 14),
          onPressed: () async {
            Navigator.of(context).pop();
            await pdfgx.callfetchAllIemData();
          },
        ),
        action: [
          IconButton(
            onPressed: () async {},
            icon: Image.asset(IconStyle.searchIcon(), scale: 20),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              height: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(0),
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
                  image: AssetImage(widget.backGroundImage),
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
                          text: widget.firstLatter,
                          style: Fontstyle.thumbnile(
                            44,
                            Color(0xffCA1212),
                            FontWeight.normal,
                          ),
                        ),
                        TextSpan(
                          text: widget.nextLeatters,
                          style: Fontstyle.thumbnile(
                            22,
                            Colors.white,
                            FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 20, 0, 5),
              child: Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    productIcon,
                    scale: 5,
                    // color: Color(0xffCA1212),
                  ),
                  RichText(
                    text: TextSpan(
                      text: productName,
                      style: Fontstyle.thumbnile(
                        28,
                        Colors.black,
                        FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ProductpagemainWidgetFutureitembuild(
              productPath: widget.productPath,
              order: sortOrder,
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.fromLTRB(50, 10, 50, 10),
        child: InkWell(
          onTap: () {
            showModalBottomSheet(
              //isScrollControlled: true,
              backgroundColor: Colors.transparent,
              context: context,
              builder: (context) {
                return Padding(
                  padding: const EdgeInsets.all(20),
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    width: double.maxFinite,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'P',
                                style: Fontstyle.thumbnile(
                                  40,
                                  Colors.red,
                                  FontWeight.bold,
                                ),
                              ),
                              TextSpan(
                                text: 'rice',
                                style: Fontstyle.thumbnile(
                                  20,
                                  Colors.black45,
                                  FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                            setState(() {
                              sortOrder = 'low to high';
                            });
                          },
                          child: RichText(
                            text: TextSpan(
                              children: [
                                WidgetSpan(
                                  child: Image.asset(
                                    IconStyle.itemstarIcon(),
                                    color: Color(0xffCA1212),
                                    scale: 12,
                                  ),
                                ),
                                TextSpan(
                                  text: ' L',
                                  style: Fontstyle.thumbnile(
                                    30,
                                    Colors.black,
                                    FontWeight.bold,
                                  ),
                                ),
                                TextSpan(
                                  text: 'ow To High  ',
                                  style: Fontstyle.thumbnile(
                                    20,
                                    Colors.black,
                                    FontWeight.normal,
                                  ),
                                ),
                                WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: Image.asset(
                                    IconStyle.rightIcon(),
                                    color: Color(0xffCA1212),
                                    scale: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                            setState(() {
                              sortOrder = 'high to low';
                            });
                          },
                          child: RichText(
                            text: TextSpan(
                              children: [
                                WidgetSpan(
                                  child: Image.asset(
                                    IconStyle.itemstarIcon(),
                                    color: Color(0xffCA1212),
                                    scale: 12,
                                  ),
                                ),
                                TextSpan(
                                  text: ' H',
                                  style: Fontstyle.thumbnile(
                                    30,
                                    Colors.black,
                                    FontWeight.bold,
                                  ),
                                ),
                                TextSpan(
                                  text: 'igh To Low  ',
                                  style: Fontstyle.thumbnile(
                                    20,
                                    Colors.black,
                                    FontWeight.normal,
                                  ),
                                ),
                                WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: InkWell(
                                    onTap: () {},
                                    child: Image.asset(
                                      IconStyle.rightIcon(),
                                      color: Color(0xffCA1212),
                                      scale: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Divider(color: Colors.red),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'D',
                                style: Fontstyle.thumbnile(
                                  40,
                                  Colors.red,
                                  FontWeight.bold,
                                ),
                              ),
                              TextSpan(
                                text: 'ate',
                                style: Fontstyle.thumbnile(
                                  20,
                                  Colors.black45,
                                  FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                            setState(() {
                              sortOrder = 'new to old';
                            });
                          },
                          child: RichText(
                            text: TextSpan(
                              children: [
                                WidgetSpan(
                                  child: Image.asset(
                                    IconStyle.itemstarIcon(),
                                    color: Color(0xffCA1212),
                                    scale: 12,
                                  ),
                                ),
                                TextSpan(
                                  text: ' N',
                                  style: Fontstyle.thumbnile(
                                    30,
                                    Colors.black,
                                    FontWeight.bold,
                                  ),
                                ),
                                TextSpan(
                                  text: 'ew To Old  ',
                                  style: Fontstyle.thumbnile(
                                    20,
                                    Colors.black,
                                    FontWeight.normal,
                                  ),
                                ),
                                WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: Image.asset(
                                    IconStyle.rightIcon(),
                                    color: Color(0xffCA1212),
                                    scale: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                            setState(() {
                              sortOrder = 'old to new';
                            });
                          },
                          child: RichText(
                            text: TextSpan(
                              children: [
                                WidgetSpan(
                                  child: Image.asset(
                                    IconStyle.itemstarIcon(),
                                    color: Color(0xffCA1212),
                                    scale: 12,
                                  ),
                                ),
                                TextSpan(
                                  text: ' O',
                                  style: Fontstyle.thumbnile(
                                    30,
                                    Colors.black,
                                    FontWeight.bold,
                                  ),
                                ),
                                TextSpan(
                                  text: 'ld To New  ',
                                  style: Fontstyle.thumbnile(
                                    20,
                                    Colors.black,
                                    FontWeight.normal,
                                  ),
                                ),
                                WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: InkWell(
                                    onTap: () {},
                                    child: Image.asset(
                                      IconStyle.rightIcon(),
                                      color: Color(0xffCA1212),
                                      scale: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
          child: ProductpagemainWidgetFlotingaction(
            productPath: widget.productPath,
          ),
        ),
      ),
    );
  }
}
