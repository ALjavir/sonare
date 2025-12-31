import 'package:flutter/widgets.dart';

class Pageviewanimation extends StatefulWidget {
  final Widget child;
  final int index;
  final PageController controller;

  const Pageviewanimation(
      {super.key,
      required this.child,
      required this.index,
      required this.controller});

  @override
  State<Pageviewanimation> createState() => _PageviewanimationState();
}

class _PageviewanimationState extends State<Pageviewanimation> {
  PageController controller = PageController();
  double currentPageValue = 0.0;

  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      setState(() {
        currentPageValue = controller.page ?? 0.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
        scale: 1.0 - (currentPageValue - widget.index).abs() * 0.5,
        child: Opacity(
            opacity: 1.0 - (currentPageValue - widget.index).abs() * 0.5,
            child: widget.child));
  }
}
