import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:sonare/animation/animationdelay/animationdelay.dart';
import 'package:sonare/features/local_features/products/controller/product_controller.dart';
import 'package:sonare/features/local_features/products/model/product_model.dart';
import 'package:sonare/features/local_features/products/widget/hero_tag/hero_tag.dart';
import 'package:sonare/navigation/appbar/appbar_style1.dart';
import 'package:sonare/theme/style/icon.dart';

class ProductPageMain extends StatefulWidget {
  final String catagoryPath;
  final ProductModel productModel;
  const ProductPageMain({
    super.key,
    required this.catagoryPath,
    required this.productModel,
  });

  @override
  State<ProductPageMain> createState() => _ProductPageMainState();
}

class _ProductPageMainState extends State<ProductPageMain> {
  final productController = Get.put(ProductController());
  @override
  Widget build(BuildContext context) {
    final type1 = widget.productModel.typesList[0].value;
    final discountPercent = widget.productModel.discountPercent;
    productController.getProductFirstTypeInfo(type1, discountPercent);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppbarStyle1(
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Image.asset(IconStyle.backIcon(), scale: 16),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Hero(
              tag: HeroTag(),
              child: Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
