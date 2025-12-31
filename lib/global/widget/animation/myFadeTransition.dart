import 'package:flutter/material.dart';

class MyFadeTransition extends StatefulWidget {
  final Duration duration;
  final Curve curve;
  final Widget child;

  const MyFadeTransition({
    super.key,
    required this.duration,
    required this.curve,
    required this.child,
  });

  @override
  State<MyFadeTransition> createState() => _MyFadeTransitionState();
}

class _MyFadeTransitionState extends State<MyFadeTransition>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: widget.curve);
    _controller.forward();
  }

  @override
  void didUpdateWidget(MyFadeTransition oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 👇 If the child changed (different key), restart animation
    if (oldWidget.child.key != widget.child.key) {
      _controller
        ..reset()
        ..forward();
    }

    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: widget.child,
    );
  }
}
