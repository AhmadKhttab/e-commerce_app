// ignore_for_file: deprecated_member_use

import 'package:e_commerce_app/view/widget/home/alertexit.dart';

import 'package:e_commerce_app/controller/home_controller.dart';
import 'package:e_commerce_app/core/class/handelingdataview.dart';

import 'package:e_commerce_app/view/widget/home/searchlist.dart';
import 'package:e_commerce_app/view/widget/appbar.dart';
import 'package:e_commerce_app/view/widget/home/card.dart';
import 'package:e_commerce_app/view/widget/home/categories.dart';
import 'package:e_commerce_app/view/widget/home/items.dart';
import 'package:e_commerce_app/view/widget/home/text.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeControllerImp());

    return Scaffold(
      body: WillPopScope(
        onWillPop: () async {
          final result = await Get.dialog<bool>(
            AlertExitApp(),
            barrierDismissible: true,
          );

          return result ?? false;
        },

        child: SafeArea(
          child: GetBuilder<HomeControllerImp>(
            builder: (controller) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: [
                    widgetAppBar(
                      text: 'Find Product',
                      onPressedSearch: controller.onSearch,
                      onPressedNoti: controller.goToNotifications,
                      onPressedFav: controller.goToFavourite,
                      onChanged: controller.checkSearch,

                      mycontroller: controller.search!,
                    ),

                    const SizedBox(height: 14),

                    HandelingDataView(
                      statusRequest: controller.statusRequest,
                      widget: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        child:
                            controller.isSearch
                                ? listDataSearch(
                                  listdata: controller.dataSearch,
                                )
                                : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    widgetCard(
                                      title: '${controller.titleHomeCard}',
                                      subtitle: '${controller.bodyHomeCard}',
                                    ),
                                    const SizedBox(height: 18),

                                    widgetText(text: 'Categories'),
                                    const SizedBox(height: 10),
                                    widgetCategories(),

                                    const SizedBox(height: 18),

                                    widgetText(text: 'Top Sellings'),
                                    const SizedBox(height: 10),
                                    widgetItems(),

                                    const SizedBox(height: 18),

                                    widgetText(text: 'Offer'),
                                    const SizedBox(height: 10),
                                    widgetItems(),
                                    const SizedBox(height: 24),
                                  ],
                                ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
