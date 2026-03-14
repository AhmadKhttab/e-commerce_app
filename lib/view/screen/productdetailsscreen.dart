import 'package:e_commerce_app/controller/productdetails_controller.dart';
import 'package:e_commerce_app/core/class/handelingdataview.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:e_commerce_app/view/widget/productdetails/bottomnavbar.dart';
import 'package:e_commerce_app/view/widget/productdetails/priceandcount.dart';
import 'package:e_commerce_app/view/widget/productdetails/subitemslist.dart';
import 'package:e_commerce_app/view/widget/productdetails/toppage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Productdetailsscreen extends StatelessWidget {
  const Productdetailsscreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ProductdetailsControllerImp());
    return GetBuilder<ProductdetailsControllerImp>(
      builder: (controller) {
        final item = controller.itemsmodel;

        return HandelingDataView(
          statusRequest: controller.statusRequest,
          widget: Scaffold(
            bottomNavigationBar: customBottomnavbar(
              onPressed: controller.goToCart,
            ),
            body: ListView(
              children: [
                Toppage(),
                const SizedBox(height: 135),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.itemsName ?? "",
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: colorApp.second,
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),

                      Priceandcount(
                        onAdd: controller.onAdd,
                        onRemove: controller.onRemove,
                        price: item.itemsPriceDiscount ?? "0",
                      ),

                      const SizedBox(height: 10),
                      Text(
                        item.itemsDesc ?? "",
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: colorApp.black,
                          fontSize: 20,
                        ),
                      ),

                      const SizedBox(height: 15),
                      Text(
                        'Color : ',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: colorApp.second,
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Subitemslist(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
