// ignore_for_file: must_be_immutable

import 'package:e_commerce_app/controller/productdetails_controller.dart';
import 'package:e_commerce_app/core/class/handelingdataview.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Priceandcount extends GetView<ProductdetailsControllerImp> {
  const Priceandcount({
    super.key,
    required this.price,
    required this.onAdd,
    required this.onRemove,
  });
  final String price;
  final void Function()? onAdd;
  final void Function()? onRemove;
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductdetailsControllerImp>(
      builder:
          (controller) => HandelingDataView(
            statusRequest: controller.statusRequest,
            widget: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: onAdd,
                      icon: Icon(Icons.add, size: 30, color: colorApp.black),
                    ),
                    Container(
                      width: 50,
                      height: 50,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: Border.all(color: colorApp.primary),
                      ),
                      child: Text(
                        '${controller.count}',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: colorApp.second,
                          fontSize: 25,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: onRemove,
                      icon: Icon(Icons.remove, size: 30, color: colorApp.black),
                    ),
                  ],
                ),
                Spacer(),
                Text(
                  '$price \$',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: colorApp.second,
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
