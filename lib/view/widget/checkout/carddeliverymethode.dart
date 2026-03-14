import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';

class Carddeliverymethode extends StatelessWidget {
  const Carddeliverymethode({
    super.key,
    required this.isActive,
    required this.image,
    required this.text,
  });
  final bool isActive;
  final String image;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: isActive == true ? colorApp.primary : null,
        border: Border.all(color: colorApp.second),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, width: 60),
          SizedBox(height: 5),
          Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isActive == true ? colorApp.white : colorApp.primary,
            ),
          ),
        ],
      ),
    );
  }
}
