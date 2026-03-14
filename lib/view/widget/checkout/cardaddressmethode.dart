import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';

class Cardaddressmethode extends StatelessWidget {
  const Cardaddressmethode({
    super.key,
    required this.isActive,
    required this.title,
    required this.subtitle,
  });
  final bool isActive;
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: isActive == true ? colorApp.primary : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(10),
      ),
      child: ListTile(
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isActive == true ? colorApp.white : null,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isActive == true ? colorApp.white : null,
          ),
        ),
      ),
    );
  }
}
