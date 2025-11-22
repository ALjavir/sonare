import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sonare/features/golobal_features/widget/loading/loading.dart';
import 'package:sonare/features/local_features/catagory/controller/catagory_controller.dart';
import 'package:sonare/features/local_features/catagory/model/catagory_model.dart';
import 'package:sonare/features/local_features/catagory/widget/header/catagory_page_header.dart';
import 'package:sonare/theme/style/font.dart';

class CatagoryPageBody extends StatefulWidget {
  final String catagoryPath;
  const CatagoryPageBody({super.key, required this.catagoryPath});

  @override
  State<CatagoryPageBody> createState() => _CatagoryPageBodyState();
}

class _CatagoryPageBodyState extends State<CatagoryPageBody> {
  final catagoryController = Get.put(CatagoryController());

  @override
  Widget build(BuildContext context) {
    final ctp = widget.catagoryPath;
    return FutureBuilder<CatagoryModel?>(
      //----------Fatching the the Product 'productPath' = prodeuct name----------//
      future: catagoryController.fetchProductcatagory(widget.catagoryPath),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Padding(padding: const EdgeInsets.all(20), child: Loading());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error is found: ${snapshot.error}'));
        } else if (snapshot.data == null) {
          return Center(child: Text('No data found'));
        } else {
          return Column(
            children: [
              CatagoryPageHeader(catagoryModel: snapshot.data),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 20, 0, 5),
                child: Row(
                  spacing: 10,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      snapshot.data!.icon,
                      scale: 5,
                      // color: Color(0xffCA1212),
                    ),
                    RichText(
                      text: TextSpan(
                        text: snapshot.data!.catagoryPath,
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
            ],
          );
        }
      },
    );
  }
}
