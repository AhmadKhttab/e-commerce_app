import 'package:e_commerce_app/controller/items_controller.dart';
import 'package:e_commerce_app/core/constant/colors.dart';

import 'package:e_commerce_app/data/model/categoriesmodel.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Categorieslistitems extends GetView<ItemsControllerImp> {
  const Categorieslistitems({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(width: 10),
        scrollDirection: Axis.horizontal,
        itemCount: controller.categories.length,
        itemBuilder: (context, index) {
          return modelCategories(
            selectedindex: index,
            categoriesmodel: Categoriesmodel.fromJson(
              controller.categories[index],
            ),
          );
        },
      ),
    );
  }
}

class modelCategories extends GetView<ItemsControllerImp> {
  const modelCategories({
    super.key,
    required this.categoriesmodel,
    required this.selectedindex,
  });
  final Categoriesmodel categoriesmodel;
  final int? selectedindex;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.changeCategories(
          selectedindex!,
          categoriesmodel.categoriesId.toString(),
        );
      },
      child: Column(
        children: [
          GetBuilder<ItemsControllerImp>(
            builder:
                (controller) => Container(
                  padding: EdgeInsets.only(right: 10, left: 10, bottom: 5),
                  decoration:
                      controller.selectedindex == selectedindex
                          ? BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                width: 3,
                                color: colorApp.primary,
                              ),
                            ),
                          )
                          : null,
                  child: Text(
                    '${categoriesmodel.categoriesName}',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
          ),
        ],
      ),
    );
  }
}
