import 'package:sonare/features/local_features/products/model/product_model.dart';

class CatagoryModel {
  String catagoryPath;
  String titleText;
  String subTitleText;
  String headerImage;
  String icon;

  CatagoryModel({
    required this.titleText,
    required this.subTitleText,

    required this.headerImage,
    required this.catagoryPath,
    required this.icon,
  });
}
