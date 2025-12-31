import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:sonare/style/font.dart';

class Appbar extends StatefulWidget implements PreferredSizeWidget {
  final Widget? leading;
  final List<Widget> action;
  Appbar({super.key, this.leading, required this.action});

  @override
  State<Appbar> createState() => _AppbarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _AppbarState extends State<Appbar> {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 50,
          sigmaY: 50,
          tileMode: TileMode.mirror,
        ),
        child: AppBar(
          forceMaterialTransparency: true,
          centerTitle: true,
          title: Text(
            "Sonaré",
            textAlign: TextAlign.center,
            style: Fontstyle.appbarFont(30, Colors.black),
          ),
          leading: widget.leading,
          actions: widget.action,
        ),
      ),
    );
  }
}
