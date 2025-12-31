import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';
import 'package:intl/intl.dart';
import 'package:sonare/feature/order/model/orderModel.dart';
import 'package:sonare/feature/order/page/orderBody.dart';
import 'package:sonare/feature/order/widget/orderBillingInfo.dart';
import 'package:sonare/feature/product/product_Contoller/mainPageProductGetXFun.dart';
import 'package:sonare/feature/order/contoller/orderDataFatchingGetx.dart';
import 'package:sonare/global/widget/loading/loading.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';
import 'package:wx_divider/wx_divider.dart';

class Ordermain extends StatefulWidget {
  const Ordermain({super.key});

  @override
  State<Ordermain> createState() => _OrdermainState();
}

class _OrdermainState extends State<Ordermain> {
  final oddgx = Get.put(Orderdatafatchinggetx());
  //Mainpageproductgetxfun mppgf = Mainpageproductgetxfun();

  final mppgf = Get.put(Mainpageproductgetxfun());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Image.asset(IconStyle.backIcon(), scale: 16),
          onPressed: () async {
            Navigator.of(context).pop();
          },
        ),
        toolbarHeight: 50,
        title: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'O',
                style: Fontstyle.thumbnile(28, Colors.black, FontWeight.bold),
              ),
              TextSpan(
                text: 'rders',
                style: Fontstyle.thumbnile(18, Colors.black, FontWeight.normal),
              ),
            ],
          ),
        ),
        actions: [],
      ),
      body: FutureBuilder<List<Ordermodel>?>(
        //----------Fatching the the Product 'productPath' = prodeuct name----------//
        future: oddgx.orderdata(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: Loading());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error is found: ${snapshot.error}'));
          } else if (snapshot.data == null || snapshot.data!.isEmpty) {
            return Center(child: Text('No data found'));
          } else {
            return ListView.separated(
              itemCount: snapshot.data!.length,
              separatorBuilder: (BuildContext context, int index) {
                return WxDivider(
                  pattern: WxDivider.dashed,
                  thickness: 1,
                  color: Colors.black12,
                );
              },
              itemBuilder: (context, index) {
                final item = snapshot.data![index];
                final dateTime = DateFormat('MMM d, yyyy').parse(item.date);
                return ExpansionTile(
                  childrenPadding: EdgeInsets.all(10),
                  backgroundColor: Colors.white,
                  shape: const RoundedRectangleBorder(
                    side: BorderSide(color: Colors.white, width: 0),
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  tilePadding: EdgeInsets.all(5),
                  leading: Container(
                    padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
                    decoration: BoxDecoration(
                      // color: Colors.blue,
                      border: Border(
                        right: BorderSide(color: Colors.black26, width: 3.0),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          DateFormat('d').format(dateTime),
                          style: Fontstyle.priceFront(22),
                        ),
                        Text(
                          DateFormat('MMM').format(dateTime),
                          style: Fontstyle.disFront(18),
                        ),
                      ],
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Due: ',
                              style: Fontstyle.disFront(
                                18,
                                // Colors.black45
                              ),
                            ),
                            TextSpan(
                              text: "${item.totalPrice.toString()}\$",
                              style: Fontstyle.priceFront(20),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        "*Est delivary 16 jun",
                        style: Fontstyle.priceFront(14),
                      ),
                    ],
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            // TextSpan(
                            //   text: 'Order: ',
                            //   style: Fontstyle.disFront(
                            //     14,
                            //     // Colors.black45
                            //   ),
                            // ),
                            TextSpan(
                              text: item.orderID,
                              style: Fontstyle.dis2front(
                                14,
                                Color.fromARGB(190, 0, 0, 255),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Color.fromARGB(190, 0, 0, 255),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          item.status,
                          style: Fontstyle.dis2front(12, Colors.white),
                        ),
                      ),
                    ],
                  ),
                  children: [
                    WxDivider(
                      direction: Axis.horizontal,
                      pattern: WxDivider.dashed,
                      color: const Color.fromARGB(122, 255, 0, 0),
                      thickness: 1.0,
                      lines: 1,
                      spacing: 5.0,
                      align: WxDividerAlign.center,
                    ),
                    Orderbody(itemList: item.items),
                    Orderbillinginfo(
                      name: item.name,
                      number: item.number,
                      address: item.address,
                    ),
                  ],
                );
              },
            );
          }
        },
      ),
    );
  }
}
