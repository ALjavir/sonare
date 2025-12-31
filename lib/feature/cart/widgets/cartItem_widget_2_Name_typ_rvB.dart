import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:sonare/feature/cart/cart_Contoller/addItemCartGetX.dart';
import 'package:sonare/style/font.dart';

class CartitemWidget2NameTypRvb extends StatefulWidget {
  final String name;
  final String itemType;
  final List<String> type;
  //final int index;
  const CartitemWidget2NameTypRvb({
    super.key,
    required this.name,
    required this.type,
    //required this.index,
    required this.itemType,
  });

  @override
  State<CartitemWidget2NameTypRvb> createState() =>
      _CartitemWidget2NameTypRvbState();
}

class _CartitemWidget2NameTypRvbState extends State<CartitemWidget2NameTypRvb> {
  final bcagx = Get.put(Additemcartgetx());

  @override
  Widget build(BuildContext context) {
    //print(widget.itemType);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.name,
                  overflow: TextOverflow.fade,
                  style: Fontstyle.nameFront(16),
                ),
                Text(
                  widget.type.join(' ● ').toUpperCase(),
                  overflow: TextOverflow.fade,
                  style: Fontstyle.disFront(12),
                ),
              ],
            ),
          ),
        ),
        Container(
          child: IconButton(
            onPressed: () {
              // print('Removing item: ${widget.name} of type ${widget.itemType}');
              bcagx.removeCartItem(widget.name, widget.itemType);
            },
            icon: Icon(Icons.cancel, color: Colors.red),
          ),
        ),
      ],
    );
  }
}
