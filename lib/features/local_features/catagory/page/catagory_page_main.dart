import 'package:flutter/material.dart';
import 'package:sonare/features/local_features/catagory/page/catagory_page_body.dart';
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarStyle1(
        leading: IconButton(
          onPressed: () async {},
          icon: Image.asset(IconStyle.searchIcon(), scale: 20),
        ),
      ),
      body: SingleChildScrollView(
        child: CatagoryPageBody(catagoryPath: widget.catagoryPath),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: SortingButtonMain(productPath: widget.catagoryPath),
    );
  }
}
