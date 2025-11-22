import 'package:flutter/material.dart';

class ProductPageMain extends StatefulWidget {
  final String catagoryPath;
  const ProductPageMain({super.key, required this.catagoryPath});

  @override
  State<ProductPageMain> createState() => _ProductPageMainState();
}

class _ProductPageMainState extends State<ProductPageMain> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white);
  }
}
