import 'package:flutter/material.dart';
import 'package:sonare/feature/product/model/productModel.dart';
import 'package:sonare/feature/product/widgets/productIyem_widget_3_1_disc.dart';
import 'package:sonare/feature/product/widgets/productIyem_widget_3_2_spec.dart';
import 'package:sonare/feature/product/widgets/productIyem_widget_3_3_soundType.dart';
import 'package:sonare/feature/product/widgets/productIyem_widget_3_4_like_notLike.dart';

class ProductpageWidget3Info extends StatefulWidget {
  final productModel item;

  const ProductpageWidget3Info({super.key, required this.item});

  @override
  State<ProductpageWidget3Info> createState() => _ProductpageWidget3InfoState();
}

class _ProductpageWidget3InfoState extends State<ProductpageWidget3Info> {
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        ProductiyemWidget3_1Disc(item: widget.item),
        ProductiyemWidget32Spec(item: widget.item),
        ProductiyemWidget33Soundtype(item: widget.item),
        ProductiyemWidget34LikeNotlike(item: widget.item),
      ],
    );
  }
}
