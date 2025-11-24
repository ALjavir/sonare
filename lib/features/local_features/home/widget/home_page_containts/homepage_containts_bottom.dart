import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/theme/style/icon.dart';

class HomepageContaintsBottom extends StatefulWidget {
  final RxDouble scrollProgress;
  const HomepageContaintsBottom({super.key, required this.scrollProgress});

  @override
  State<HomepageContaintsBottom> createState() =>
      _HomepageContaintsBottomState();
}

class _HomepageContaintsBottomState extends State<HomepageContaintsBottom> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(10),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: widget.scrollProgress.value,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  curve: Curves.easeOut,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                      stops: [0.2, 0.8],
                      colors: [Color(0xFF654ea3), Color(0xFFeaafc8)],
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 20,
                  sigmaY: 20,
                  tileMode: TileMode.mirror,
                ),
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: widget.scrollProgress.value == 1.0
                        ? const Color.fromARGB(235, 255, 255, 255)
                        : Colors.transparent,
                    boxShadow: [
                      BoxShadow(
                        color: widget.scrollProgress.value == 1.0
                            ? Colors.black
                            : Colors.transparent,
                        blurRadius: 4,
                        spreadRadius: 1,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),

                  // disabledColor: Colors.blue,
                  // onPressed: () {},
                  child: Image.asset(
                    IconStyle.rightIcon(),
                    scale: 20,
                    color: widget.scrollProgress.value == 1.0
                        ? Colors.black
                        : Colors.black26,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
