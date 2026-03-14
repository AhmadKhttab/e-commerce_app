import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';

class Cardpaymentmethode extends StatelessWidget {
  const Cardpaymentmethode({
    super.key,
    required this.text,
    required this.isActive,
  });
  final String text;
  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: isActive == true ? colorApp.primary : colorApp.second,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: colorApp.white,
          height: 1,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
