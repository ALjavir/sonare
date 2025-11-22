import 'package:flutter/material.dart';
import 'package:sonare/features/local_features/products/model/product_model.dart';

class ProductPageBody extends StatefulWidget {
  final ProductModel productModel;
  final String productPath;
  const ProductPageBody({
    super.key,
    required this.productModel,
    required this.productPath,
  });

  @override
  State<ProductPageBody> createState() => _ProductPageBodyState();
}

class _ProductPageBodyState extends State<ProductPageBody> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
