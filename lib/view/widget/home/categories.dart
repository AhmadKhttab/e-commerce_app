import 'package:e_commerce_app/controller/home_controller.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';
import 'package:e_commerce_app/core/constant/colors.dart';

import 'package:e_commerce_app/data/model/categoriesmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class widgetCategories extends GetView<HomeControllerImp> {
  const widgetCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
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

class modelCategories extends GetView<HomeControllerImp> {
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
        controller.goToItems(
          controller.categories,
          selectedindex!,
          categoriesmodel.categoriesId!,
        );
      },
      child: Column(
        children: [
          Container(
            height: 100,
            width: 85,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: colorApp.third,
            ),
            child: Image.network(
              '${Applink.imageCategories}/${categoriesmodel.categoriesImage}',
            ),
          ),
          SizedBox(height: 5),
          Text('${categoriesmodel.categoriesName}'),
        ],
      ),
    );
  }
}
