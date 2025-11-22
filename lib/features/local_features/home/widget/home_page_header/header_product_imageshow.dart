import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class HeaderProductImageshow extends StatefulWidget {
  final String imageUrl;
  const HeaderProductImageshow({super.key, required this.imageUrl});

  @override
  State<HeaderProductImageshow> createState() => _HeaderImageshowState();
}

class _HeaderImageshowState extends State<HeaderProductImageshow> {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: CachedNetworkImage(
        imageUrl: widget.imageUrl,
        fit: BoxFit.cover,
        placeholder: (context, url) => const Center(
          child: CircularProgressIndicator(
            color: Color.fromRGBO(0, 0, 0, 0.541),
          ),
        ),
        errorWidget: (context, url, error) =>
            const Icon(Icons.broken_image, color: Colors.grey, size: 50),
        imageBuilder: (context, imageProvider) => Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(
              image: imageProvider,
              fit: BoxFit.cover,
              colorFilter: const ColorFilter.mode(
                Colors.black26,
                BlendMode.darken,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
