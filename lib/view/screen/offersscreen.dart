import 'package:e_commerce_app/controller/favourite_controller.dart';
import 'package:e_commerce_app/controller/favouritedata_controller.dart';
import 'package:e_commerce_app/controller/offers_controller.dart';
import 'package:e_commerce_app/core/class/handelingdataview.dart';
import 'package:e_commerce_app/view/widget/appbar.dart';
import 'package:e_commerce_app/view/widget/home/customlistitemsoffers.dart';
import 'package:e_commerce_app/view/widget/home/searchlist.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';

class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OffersControllerImp());
    Get.put(FavouritedatacontrollerImp());
    Get.put(FavouriteControllerImp());

    return Scaffold(
      appBar: AppBar(title: const Text("Offers")),
      body: GetBuilder<OffersControllerImp>(
        builder: (controller) {
          return HandelingDataView(
            statusRequest: controller.statusRequest,
            widget: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              children: [
                widgetAppBar(
                  onChanged: controller.checkSearch,
                  mycontroller: controller.search ?? TextEditingController(),
                  text: 'find product',
                  onPressedSearch: controller.onSearch,
                  onPressedNoti: () {},
                  // controller.goToNotifications,
                  onPressedFav: () {},
                  // controller.goToFavourite,
                ),
                const SizedBox(height: 12),

                if (!controller.isSearch)
                  ListView.builder(
                    itemCount: controller.data.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder:
                        (context, index) => CustomListItemsOffers(
                          onDetails: () {},
                          itemsmodel: controller.data[index],
                        ),
                  )
                else
                  listDataSearch(listdata: controller.dataSearch),
              ],
            ),
          );
        },
      ),
    );
  }
}
