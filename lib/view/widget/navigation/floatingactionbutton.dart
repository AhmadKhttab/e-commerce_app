// ignore_for_file: camel_case_types

import 'package:e_commerce_app/controller/navigation_controller.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class widgetFloatingactionbutton extends StatelessWidget {
  const widgetFloatingactionbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NavigationControllerImp>(
      builder:
          (controller) => FloatingActionButton(
            backgroundColor: colorApp.primary,
            onPressed: () {
              controller.goToBasket();
            },
            shape: CircleBorder(),
            child: Icon(
              Icons.shopping_basket_outlined,
              size: 25,
              color: Colors.black.withOpacity(0.5),
            ),
          ),
    );
  }
}
