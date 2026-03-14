import 'package:e_commerce_app/controller/cart_controller.dart';
import 'package:e_commerce_app/core/class/handelingdataview.dart';
import 'package:e_commerce_app/view/widget/cart/appcart.dart';
import 'package:e_commerce_app/view/widget/cart/custombottomnavbar.dart';
import 'package:e_commerce_app/view/widget/cart/customcard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CartControllerImp>(
      builder:
          (controller) => HandelingDataView(
            statusRequest: controller.statusRequest,
            widget: Scaffold(
              appBar: AppBar(title: Text("My Cart")),
              bottomNavigationBar: Custombottomnavbar(
                onApplyCuppon: () {
                  controller.checkcuppon();
                },
                cupponcontroller: controller.cupponcontroller,
                price: controller.totalprice.toString(),
                discount: "${controller.discountcuppon} %",
                totalprice: controller.getTotalPrice().toString(),
              ),
              body: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),
                      customAppcart(
                        itemscount: controller.totalitems.toString(),
                      ),
                      SizedBox(height: 15),
                      ...List.generate(controller.data.length, (index) {
                        return Customcard(
                          onAdd: () async {
                            await controller.addCart(
                              controller.data[index].itemsId.toString(),
                            );
                            controller.refereshPage();
                          },
                          onRemove: () async {
                            await controller.removeCart(
                              controller.data[index].itemsId.toString(),
                            );
                            controller.refereshPage();
                          },
                          image: '${controller.data[index].itemsImage}',
                          name: controller.data[index].itemsName ?? "",
                          price:
                              (controller.data[index].itemsPrice ?? 0)
                                  .toString(),
                          count:
                              (controller.data[index].countitems ?? 0)
                                  .toString(),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ),
    );
  }
}
