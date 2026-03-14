// ignore_for_file: camel_case_types, must_be_immutable

import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/controller/favouritedata_controller.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:e_commerce_app/data/model/favouritemodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Favouritelist extends GetView<FavouritedatacontrollerImp> {
  const Favouritelist({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FavouritedatacontrollerImp>(
      builder:
          (controller) => GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: controller.data.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.74,
            ),
            itemBuilder:
                (contetx, index) => favmodel(favModel: controller.data[index]),
          ),
    );
  }
}

class favmodel extends GetView<FavouritedatacontrollerImp> {
  favmodel({super.key, required this.favModel});
  favouritemodel favModel;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            CachedNetworkImage(
              imageUrl: '${Applink.imageItems}/${favModel.itemsImage}',
              height: 135,
            ),

            Text(
              "${favModel.itemsName}",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: colorApp.black,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Rating 3.5'),
                Container(
                  alignment: Alignment.bottomCenter,
                  height: 22,
                  child: Row(
                    children: [
                      ...List.generate(
                        5,
                        (index) => Icon(Icons.star, size: 15),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${favModel.itemsPrice} \$ ',
                  style: TextStyle(
                    color: colorApp.red,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    controller.deleteData(favModel.favouriteId.toString());
                  },
                  icon: Icon(Icons.favorite, color: colorApp.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
