// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sonare/feature/cart/cart_Contoller/addItemCartGetX.dart';
import 'package:sonare/feature/cart/model/cartItemModel.dart';
import 'package:sonare/feature/cart/pages/cartPage_body.dart';
import 'package:sonare/feature/chackOut/contoller/contoller.dart';
import 'package:sonare/feature/chackOut/pages/ChackOutMain.dart';
import 'package:sonare/feature/home/page/homePage.dart';
import 'package:sonare/global/conroller/productDataFachingGetX.dart';
import 'package:sonare/global/widget/errors/Widget_Snakbar.dart';
import 'package:sonare/global/widget/loading/loading.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class CartpageMain extends StatefulWidget {
  final List<CartItemModel> cartItemsChecked;

  const CartpageMain({super.key, required this.cartItemsChecked});

  @override
  State<CartpageMain> createState() => _CartpageMainState();
}

class _CartpageMainState extends State<CartpageMain> {
  //bool showTopContainer = true;

  final pdfgx = Get.put(Productdatafachinggetx());
  final bcagx = Get.put(Additemcartgetx());
  final cogx = Get.put(CahckOutContoller());

  @override
  Widget build(BuildContext context) {
    RxInt numberOfItems = bcagx.cartItems.length.obs;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          icon: Image.asset(IconStyle.backIcon(), scale: 14),
          onPressed: () async {
            Navigator.of(context).pop();
          },
        ),
        title: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'C',
                style: Fontstyle.thumbnile(28, Colors.black, FontWeight.bold),
              ),
              TextSpan(
                text: 'art',
                style: Fontstyle.thumbnile(18, Colors.black, FontWeight.normal),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            onPressed: () async {
              await pdfgx.callfetchAllIemData();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => Homepage()),
              );
            },
            icon: Image.asset(IconStyle.homeIcon(), scale: 16),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Obx(
              () => Text(
                '${numberOfItems.value} items in your cart',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.black45,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            CartpageBody(cartItemsChecked: widget.cartItemsChecked),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(15),
        child: Container(
          width: double.maxFinite,
          child: TextButton.icon(
            onPressed: () async {
              Get.dialog(Center(child: Loading()));

              await cogx.setFinalChackOutItems();

              await cogx.fetchFear();

              Get.back();
              if (cogx.finalOrderItems.isEmpty) {
                showMySnackBar(
                  context,
                  title: "Sorry",
                  subtitle: "Please add product to your cart First.",
                  iconName: IconStyle.worningIcon(),
                  color1: Colors.red,
                  color2: Colors.white,
                );
              } else if (cogx.finalOrderItems.isNotEmpty) {
                Get.to(() => ChackOutMain());
              }
            },
            iconAlignment: IconAlignment.end,
            label: Text(
              "Place The Order",
              textAlign: TextAlign.center,
              style: Fontstyle.thumbnile(24, Colors.white, FontWeight.bold),
            ),
            icon: Image.asset(
              IconStyle.rightIcon(),
              scale: 18,
              color: Colors.white,
            ),
            style: TextButton.styleFrom(
              backgroundColor: Color(0xff0000ff),
              textStyle: const TextStyle(fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }
}
