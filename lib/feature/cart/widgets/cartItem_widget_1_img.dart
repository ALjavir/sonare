import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CartitemWidget1Img extends StatefulWidget {
  final String imgUrl;
  CartitemWidget1Img({super.key, required this.imgUrl});

  @override
  State<CartitemWidget1Img> createState() => _CartitemWidget1ImgState();
}

class _CartitemWidget1ImgState extends State<CartitemWidget1Img> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 0,
      child: Container(
        height: 100,
        width: 100,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: CachedNetworkImage(
            imageUrl: widget.imgUrl,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
