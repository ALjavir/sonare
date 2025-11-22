import 'package:flutter/material.dart';
import 'package:sonare/features/local_features/products/model/product_model.dart';

class HomeModel {
  List<HeaderProduct> header;
  ProductCatagory productCatagory;
  CatagoryIcon catagoryIcon;
  HomeModel({
    required this.header,
    required this.productCatagory,
    required this.catagoryIcon,
  });
}

class HeaderProduct {
  String? title;
  String subtitle;
  ProductModel? product;
  HeaderProduct({this.title, required this.subtitle, this.product});
}

class ProductCatagory {
  Widget title;
  List<ProductModel> product;
  ProductCatagory({required this.title, required this.product});
}

class CatagoryIcon {
  String name;
  Image image;
  CatagoryIcon({required this.name, required this.image});
}
