import 'package:e_commerce_app/controller/favouritedata_controller.dart';
import 'package:e_commerce_app/core/class/handelingdataview.dart';
import 'package:e_commerce_app/view/widget/home/searchlist.dart';

import 'package:e_commerce_app/view/widget/appbar.dart';
import 'package:e_commerce_app/view/widget/favourite/favouritelist.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavouriteScreen extends GetView<FavouritedatacontrollerImp> {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(FavouritedatacontrollerImp());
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
              onPressedNoti: () {
                // controller.goToNotifications();
              },
              onPressedFav: () {
                controller.goToFavourite();
              },
            ),
            GetBuilder<FavouritedatacontrollerImp>(
              builder:
                  (controller) => HandelingDataView(
                    statusRequest: controller.statusRequest,
                    widget:
                        !controller.isSearch
                            ? Favouritelist()
                            : listDataSearch(listdata: controller.dataSearch),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
