import 'package:flutter/material.dart';

class MyAnimatedPhysicalModel extends StatefulWidget {
  final bool shouldAnimate;
  final Widget child;
  final double padding;
  const MyAnimatedPhysicalModel(
      {super.key,
      required this.shouldAnimate,
      required this.child,
      required this.padding});

  @override
  State<MyAnimatedPhysicalModel> createState() =>
      _MyAnimatedPhysicalModelState();
}

class _MyAnimatedPhysicalModelState extends State<MyAnimatedPhysicalModel> {
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: widget.shouldAnimate
          ? const Duration(milliseconds: 800)
          : Duration.zero,
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: widget.shouldAnimate ? 4 : 0,
            spreadRadius: widget.shouldAnimate ? 1 : 0,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(widget.padding),
        child: widget.child,
      ),
    );
  }
}
