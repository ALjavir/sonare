import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sonare/feature/chackOut/contoller/contoller.dart';
import 'package:sonare/feature/chackOut/pages/ChackOutBody.dart';
import 'package:sonare/feature/chackOut/widget/ChackOutMain_widget_paymentMethod.dart';
import 'package:sonare/feature/chackOut/widget/ChackOutMain_widget_top.dart';
import 'package:sonare/feature/chackOut/widget/ChackOutMain_widget_totalPrice.dart';
import 'package:sonare/feature/chackOut/widget/ChackOutMain_widget_userInfo.dart';
import 'package:sonare/feature/customer/controller/user_info_controller.dart';
import 'package:sonare/feature/order/model/orderModel.dart';

import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';
import 'package:wx_divider/wx_divider.dart';

class ChackOutMain extends StatefulWidget {
  const ChackOutMain({super.key});

  @override
  State<ChackOutMain> createState() => _OrdermainState();
}

class _OrdermainState extends State<ChackOutMain> {
  final cogx = Get.put(CahckOutContoller());
  final userInfoController = Get.put(UserInfoController());

  String orderId = '';
  int fare = 0;
  double finalTotalPrice = 0;

  final date = DateFormat('MMM d, yyyy').format(DateTime.now());

  @override
  Widget build(BuildContext context) {
    orderId = cogx.getOrderID();

    if (userInfoController.loadedUserInfo.division == "Dhaka") {
      fare = cogx.fareData.value!.inSideDhaka;
    } else {
      fare = cogx.fareData.value!.inSideDhaka;
    }

    double totalPrice = cogx.totalOrderPrice + fare + 0.0;
    final taxRate = cogx.fareData.value!.tax / 100;
    totalPrice = totalPrice + (totalPrice * taxRate);
    finalTotalPrice = totalPrice;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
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
                text: 'hack Ourt',
                style: Fontstyle.thumbnile(18, Colors.black, FontWeight.normal),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 80),
          child: Column(
            spacing: 0,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ChackoutmainWidgetTop(orderId: orderId, date: date),
              WxDivider(
                direction: Axis.horizontal,
                pattern: WxDivider.dashed,
                color: const Color.fromARGB(122, 255, 0, 0),
                thickness: 1.0,
                lines: 1,
                spacing: 5.0,
                align: WxDividerAlign.center,
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  // border: Border.all(color: Colors.black12),
                  boxShadow: [
                    // BoxShadow(
                    //   color: Colors.black26,
                    //   blurRadius: 4,
                    //   spreadRadius: 1,
                    //   offset: const Offset(0, 0),
                    // ),
                  ],
                  borderRadius: BorderRadius.circular(0),
                ),
                child: Column(
                  children: [
                    Chackoutbody(itemList: cogx.finalOrderItems),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                      child: WxDivider(
                        pattern: WxDivider.dashed,
                        thickness: 1,
                        color: Colors.black12,
                      ),
                    ),
                    // SizedBox(height: 20),
                    ChackoutmainWidgetTotalprice(
                      Division: cogx.userInfoController.loadedUserInfo.division,
                      fare: fare,
                      itemtotal: finalTotalPrice,
                      tex: cogx.fareData.value!.tax,
                    ),
                  ],
                ),
              ),
              ChackoutmainWidgetPaymentmethod(),
              ChackoutmainWidgetUserinfo(
                user: cogx.userInfoController.loadedUserInfo,
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.fromLTRB(50, 10, 50, 10),
        child: Container(
          width: double.maxFinite,
          child: TextButton(
            onPressed: () {
              final orderIs = Ordermodel(
                uid: cogx.userInfoController.loadedUserInfo.uid!,
                orderID: orderId,
                date: date,
                name: cogx.userInfoController.loadedUserInfo.name,
                totalPrice: finalTotalPrice,
                items: cogx.finalOrderItems,
                address: cogx.userInfoController.loadedUserInfo.address,
                number: cogx.userInfoController.loadedUserInfo.phone,
                status: 'Placed',
              );
              cogx.saveOrderIndataBase(orderIs, context);
            },
            child: Text(
              "Confirm",
              textAlign: TextAlign.center,
              style: Fontstyle.thumbnile(22, Colors.white, FontWeight.bold),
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
