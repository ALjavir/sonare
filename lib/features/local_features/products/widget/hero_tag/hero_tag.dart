import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sonare/features/golobal_features/widget/error/error_image.dart';

class HeroTag extends StatefulWidget {
  final String? imageUrl;

  const HeroTag({super.key, this.imageUrl});

  @override
  State<HeroTag> createState() => _HeroTagState();
}

class _HeroTagState extends State<HeroTag> {
  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      height: 200,
      width: 300,
      alignment: Alignment.center,
      imageUrl: widget.imageUrl!,
      fit: BoxFit.cover,
      placeholder: (context, url) =>
          Center(child: CircularProgressIndicator(color: Colors.black54)),
      errorWidget: (context, url, error) => ErrorImage(),
    );
  }
}
