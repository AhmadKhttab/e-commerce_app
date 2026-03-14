// ignore_for_file: must_be_immutable, camel_case_types, deprecated_member_use

import 'package:e_commerce_app/controller/home_controller.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:e_commerce_app/core/function/translationdata.dart';
import 'package:e_commerce_app/data/model/itemsmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class widgetItems extends GetView<HomeControllerImp> {
  const widgetItems({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,

      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) => SizedBox(width: 10),
        itemCount: controller.items.length,
        itemBuilder: (context, index) {
          return modelItems(
            itemsmodel: itemsModel.fromJson(controller.items[index]),
          );
        },
      ),
    );
  }
}

class modelItems extends GetView<HomeControllerImp> {
  modelItems({super.key, required this.itemsmodel});
  itemsModel itemsmodel;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.goToItemsProductDetails(itemsmodel);
      },
      child: Stack(
        children: [
          SizedBox(
            height: 200,
            child: Image.network(
              '${Applink.imageItems}/${itemsmodel.itemsImage}',

              width: 175,
              height: 175,
            ),
          ),
          Container(
            height: 200,
            width: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: colorApp.black.withOpacity(0.2),
            ),
          ),
          Positioned(
            top: 0,
            left: 10,
            child: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                '${translationData(itemsmodel.itemsName, itemsmodel.itemsNameAr)}',

                style: TextStyle(
                  fontSize: 17,
                  color: colorApp.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
