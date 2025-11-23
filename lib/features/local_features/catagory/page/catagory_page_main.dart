import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/features/local_features/catagory/controller/catagory_controller.dart';
import 'package:sonare/features/local_features/catagory/widget/containts/catagory_page_containts.dart';
import 'package:sonare/features/local_features/catagory/widget/header/catagory_page_header.dart';
import 'package:sonare/features/local_features/catagory/widget/sorting/sorting_button_main.dart';
import 'package:sonare/navigation/appbar/appbar_style1.dart';
import 'package:sonare/theme/style/icon.dart';

class CatagoryPageMain extends StatefulWidget {
  final String catagoryPath;
  const CatagoryPageMain({super.key, required this.catagoryPath});

  @override
  State<CatagoryPageMain> createState() => _CatagoryPageMainState();
}

class _CatagoryPageMainState extends State<CatagoryPageMain> {
  final catagoryController = Get.put(CatagoryController());
  RxString sortBy = 'high to low'.obs;

  @override
  Widget build(BuildContext context) {
    print("This is sortBy from mainPage: $sortBy");
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppbarStyle1(
        leading: IconButton(
          onPressed: () async {},
          icon: Image.asset(IconStyle.searchIcon(), scale: 20),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CatagoryPageHeader(
              catagoryController: catagoryController,
              catagoryPath: widget.catagoryPath,
            ),
            CatagoryPageContaints(
              productPath: widget.catagoryPath,
              sortBy: sortBy,
              catagoryController: catagoryController,
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: SortingButtonMain(
        productPath: widget.catagoryPath,
        sortBy: sortBy,
      ),
    );
  }
}
