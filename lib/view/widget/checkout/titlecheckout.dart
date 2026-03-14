import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';

class Titlecheckout extends StatelessWidget {
  const Titlecheckout({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 16,
        color: colorApp.second,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
