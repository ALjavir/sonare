import 'package:flutter/material.dart';

class ErrorwidgetImage extends StatelessWidget {
  const ErrorwidgetImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        color: Colors.grey[200],
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.broken_image, color: Colors.red, size: 50),
              SizedBox(height: 8),
              Text(
                "Check Internet Connection",
                style: TextStyle(color: Colors.red),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
