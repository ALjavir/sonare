import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:sonare/features/local_features/products/model/product_model.dart';
import 'package:sonare/navigation/routes/routes_controller.dart';
import 'package:sonare/theme/style/font.dart';
import 'package:sonare/theme/style/icon.dart';

class HeaderProductButton extends StatefulWidget {
  final ProductModel productModel;
  final String productPath;

  const HeaderProductButton({
    super.key,
    required this.productModel,
    required this.productPath,
  });

  @override
  State<HeaderProductButton> createState() => _HeaderProductButtonState();
}

class _HeaderProductButtonState extends State<HeaderProductButton> {
  final routesController = Get.put(RoutesController());
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: InkWell(
        onTap: () {
          routesController.product(widget.productModel, widget.productPath);
        },
        child: Container(
          alignment: Alignment.center,
          height: 50,
          width: 120,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.white70,
                blurRadius: 4,
                spreadRadius: 1,
                offset: const Offset(0, 0),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Shop",
                style: Fontstyle.thumbnile(22, Colors.black, FontWeight.normal),
              ),
              Image.asset(
                IconStyle.rightIcon(),
                scale: 16,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
