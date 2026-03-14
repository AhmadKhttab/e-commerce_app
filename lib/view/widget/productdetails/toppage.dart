import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/controller/productdetails_controller.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Toppage extends GetView<ProductdetailsControllerImp> {
  const Toppage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
            color: colorApp.primary,
          ),
        ),
        Positioned(
          top: 30,
          right: Get.width / 9,
          left: Get.width / 9,
          child: Hero(
            tag: '${controller.itemsmodel.itemsId}',
            child: CachedNetworkImage(
              imageUrl:
                  '${Applink.imageItems}/${controller.itemsmodel.itemsImage}',
              height: 350,
            ),
          ),
        ),
      ],
    );
  }
}
