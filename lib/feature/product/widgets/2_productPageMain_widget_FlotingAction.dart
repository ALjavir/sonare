import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:sonare/style/font.dart';
import 'package:sonare/style/icon.dart';

class ProductpagemainWidgetFlotingaction extends StatefulWidget {
  final String productPath;

  const ProductpagemainWidgetFlotingaction({
    super.key,
    required this.productPath,
  });

  @override
  State<ProductpagemainWidgetFlotingaction> createState() =>
      _ProductpagemainWidgetFlotingactionState();
}

class _ProductpagemainWidgetFlotingactionState
    extends State<ProductpagemainWidgetFlotingaction> {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // blur strength
        child: Container(
          height: 50,
          decoration: BoxDecoration(
            color: Colors.black26,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white),
          ),
          alignment: Alignment.center,
          child: Row(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                IconStyle.fillterIcon(),
                color: Color(0xffCA1212),
                scale: 20,
              ),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Filter ",
                      style: Fontstyle.thumbnile(
                        18,
                        Colors.white,
                        FontWeight.bold,
                      ),
                    ),
                    if (widget.productPath == 'iemPath')
                      TextSpan(
                        text: "IEM",
                        style: Fontstyle.thumbnile(
                          18,
                          Colors.white,
                          FontWeight.bold,
                        ),
                      )
                    else if (widget.productPath == 'HeadphonePath')
                      TextSpan(
                        text: "Headphone",
                        style: Fontstyle.thumbnile(
                          18,
                          Colors.white,
                          FontWeight.bold,
                        ),
                      )
                    else if (widget.productPath == 'potableDacPath')
                      TextSpan(
                        text: "AMP & DAC",
                        style: Fontstyle.thumbnile(
                          18,
                          Colors.white,
                          FontWeight.bold,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
