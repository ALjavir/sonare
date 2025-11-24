import 'package:flutter/material.dart';

class ProductImages extends StatefulWidget {
  final List<String> imageList;

  const ProductImages({super.key, required this.imageList});

  @override
  State<ProductImages> createState() => _ProductImagesState();
}

class _ProductImagesState extends State<ProductImages> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
