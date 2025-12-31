import 'package:flutter/material.dart';

class Animationdelay extends StatefulWidget {
  final Widget child;
  final Duration delay;
  const Animationdelay({super.key, required this.child, required this.delay});

  @override
  State<Animationdelay> createState() => _AnimationdelayState();
}

class _AnimationdelayState extends State<Animationdelay> {
  bool _show = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(widget.delay, () {
      if (mounted) setState(() => _show = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: widget.delay,
      child: _show ? widget.child : const SizedBox.shrink(),
      switchInCurve: Curves.easeInCirc,
      switchOutCurve: Curves.easeOutCirc,
    );
  }
}
