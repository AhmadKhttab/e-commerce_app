import 'package:e_commerce_app/controller/productdetails_controller.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Subitemslist extends GetView<ProductdetailsControllerImp> {
  const Subitemslist({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ...List.generate(
          controller.color.length,
          (index) => Container(
            margin: EdgeInsets.only(right: 10),
            alignment: Alignment.center,
            height: 60,
            width: 90,
            decoration: BoxDecoration(
              color:
                  controller.color[index]['active'] == '1'
                      ? colorApp.primary
                      : Colors.white,
              border: Border.all(width: 1.2, color: colorApp.primary),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              controller.color[index]['name'],
              style: TextStyle(
                color:
                    controller.color[index]['active'] == '1'
                        ? colorApp.white
                        : colorApp.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
