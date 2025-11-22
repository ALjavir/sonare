import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:sonare/theme/style/font.dart';
import 'package:sonare/theme/style/icon.dart';

class SortingButtonBody extends StatefulWidget {
  final String productPath;
  const SortingButtonBody({super.key, required this.productPath});

  @override
  State<SortingButtonBody> createState() => _SortingButtonBodyState();
}

class _SortingButtonBodyState extends State<SortingButtonBody> {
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
                    if (widget.productPath == 'IEM')
                      TextSpan(
                        text: "IEM",
                        style: Fontstyle.thumbnile(
                          18,
                          Colors.white,
                          FontWeight.bold,
                        ),
                      )
                    else if (widget.productPath == 'Headphone')
                      TextSpan(
                        text: "Headphone",
                        style: Fontstyle.thumbnile(
                          18,
                          Colors.white,
                          FontWeight.bold,
                        ),
                      )
                    else if (widget.productPath == 'potableDac')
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
