import 'package:flutter/material.dart';

class Loading extends StatelessWidget {
  const Loading({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: CircleAvatar(
          radius: 50,
          backgroundImage: AssetImage(
            'lib/assets/images/loading.gif',
          )),
    );
  }
}
