import 'package:e_commerce_app/controller/items_controller.dart';
import 'package:e_commerce_app/core/class/handelingdataview.dart';
import 'package:e_commerce_app/view/widget/home/searchlist.dart';
import 'package:e_commerce_app/view/widget/appbar.dart';
import 'package:e_commerce_app/view/widget/items/categorieslistitems.dart';
import 'package:e_commerce_app/view/widget/items/itemslist.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Itemsscreen extends GetView<ItemsControllerImp> {
  const Itemsscreen({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(ItemsControllerImp());
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: [
            widgetAppBar(
              onChanged: (val) {
                controller.checkSearch(val);
              },
              mycontroller: controller.search!,
              text: 'find product',
              onPressedSearch: () {
                controller.onSearch();
              },
              onPressedNoti: () {},
              onPressedFav: () {
                controller.goToFavourite();
              },
            ),
            SizedBox(height: 10),
            Categorieslistitems(),
            SizedBox(height: 10),
            GetBuilder<ItemsControllerImp>(
              builder:
                  (controller) => HandelingDataView(
                    statusRequest: controller.statusRequest,
                    widget:
                        !controller.isSearch
                            ? Itemslist()
                            : listDataSearch(listdata: controller.dataSearch),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
