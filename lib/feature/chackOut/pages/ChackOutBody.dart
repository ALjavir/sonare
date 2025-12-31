import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sonare/feature/cart/model/cartItemModel.dart';
import 'package:sonare/style/font.dart';
import 'package:wx_divider/wx_divider.dart';

class Chackoutbody extends StatefulWidget {
  final List<CartItemModel> itemList;

  const Chackoutbody({super.key, required this.itemList});

  @override
  State<Chackoutbody> createState() => _ChackoutbodyState();
}

class _ChackoutbodyState extends State<Chackoutbody> {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(8),
      shrinkWrap: true,
      itemCount: widget.itemList.length,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (BuildContext context, int index) {
        return Padding(
          padding: const EdgeInsets.all(5),
          child: WxDivider(
            pattern: WxDivider.dashed,
            thickness: 1,
            color: Colors.black12,
          ),
        );
      },
      itemBuilder: (context, index) {
        final item = widget.itemList[index];

        return Container(
          alignment: Alignment.centerRight,
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Row(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: CachedNetworkImage(
                        height: 70,
                        width: 70,
                        imageUrl: item.image,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "${item.name}\n",
                              style: Fontstyle.nameFront(14),
                            ),
                            TextSpan(
                              text: item.selectedItemtypeString
                                  .join(' ● ')
                                  .toUpperCase(),
                              style: Fontstyle.disFront(12),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 1,
                child: Center(
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: item.selectedquantity.toString(),
                          style: Fontstyle.priceFront(16),
                        ),
                        TextSpan(text: ' X ', style: Fontstyle.disFront(14)),
                        TextSpan(
                          text: "${item.selectedPrice}\$",
                          style: Fontstyle.priceFront(18),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
