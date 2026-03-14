// ignore_for_file: void_checks, must_be_immutable

import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/controller/favourite_controller.dart';
import 'package:e_commerce_app/controller/items_controller.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:e_commerce_app/core/constant/imageasset.dart';
import 'package:e_commerce_app/data/model/itemsmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Itemslist extends GetView<ItemsControllerImp> {
  Itemslist({super.key});

  final FavouriteControllerImp favcontroller = Get.put(
    FavouriteControllerImp(),
  );

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: controller.data.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,

        // ✅ أهم سطر: يمنع overflow داخل Grid
        mainAxisExtent: 260,
      ),
      itemBuilder: (context, index) {
        favcontroller.isFavourite[controller.data[index]["items_id"]] =
            controller.data[index]["favourite"].toString();

        return modelItems(
          itemsmodel: itemsModel.fromJson(controller.data[index]),
        );
      },
    );
  }
}

// ignore: must_be_imm
class modelItems extends GetView<ItemsControllerImp> {
  modelItems({super.key, required this.itemsmodel});

  itemsModel itemsmodel;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => controller.goToItemsProductDetails(itemsmodel),
      borderRadius: BorderRadius.circular(12),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // الصورة
                  Hero(
                    tag: '${itemsmodel.itemsId!}',
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: SizedBox(
                        height: 120,
                        width: double.infinity,
                        child: CachedNetworkImage(
                          imageUrl:
                              '${Applink.imageItems}/${itemsmodel.itemsImage}',
                          fit: BoxFit.cover,
                          errorWidget:
                              (context, url, error) => Container(
                                color: Colors.black12,
                                alignment: Alignment.center,
                                child: const Icon(Icons.broken_image),
                              ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // اسم المنتج (منع التمدد)
                  Text(
                    "${itemsmodel.itemsName}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: colorApp.black,
                    ),
                  ),

                  const SizedBox(height: 6),

                  // وقت التوصيل
                  Row(
                    children: [
                      Icon(Icons.timer_sharp, color: colorApp.grey, size: 18),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          "${controller.deliveryTime} Minute",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontFamily: "sans"),
                        ),
                      ),
                    ],
                  ),

                  const Spacer(), // ✅ يمنع overflow ويثبت الصف الأخير تحت
                  // السعر + فاف
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${itemsmodel.itemsPriceDiscount} \$ ',
                        style: TextStyle(
                          color: colorApp.red,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      GetBuilder<FavouriteControllerImp>(
                        builder:
                            (fav) => SizedBox(
                              width: 40,
                              height: 40,
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                onPressed: () {
                                  if (fav.isFavourite[itemsmodel.itemsId] ==
                                      "1") {
                                    fav.setFavourite(itemsmodel.itemsId, "0");
                                    fav.removeFav(itemsmodel.itemsId!);
                                  } else {
                                    fav.setFavourite(itemsmodel.itemsId, "1");
                                    fav.addFav(itemsmodel.itemsId.toString());
                                  }
                                },
                                icon: Icon(
                                  fav.isFavourite[itemsmodel.itemsId] == "1"
                                      ? Icons.favorite
                                      : Icons.favorite_outline_outlined,
                                  color: colorApp.red,
                                ),
                              ),
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // علامة الخصم
            if (itemsmodel.itemsDiscount != 0)
              Positioned(
                top: 6,
                left: 6,
                child: Image.asset(imageAsset.sale, width: 40),
              ),
          ],
        ),
      ),
    );
  }
}
