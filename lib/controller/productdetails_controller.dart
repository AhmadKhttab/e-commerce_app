import 'package:e_commerce_app/controller/cart_controller.dart';
import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/function/handelingdata.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:e_commerce_app/data/datasources/remote/home/cartdata.dart';
import 'package:e_commerce_app/data/model/itemsmodel.dart';
import 'package:e_commerce_app/view/widget/favourite/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class ProductdetailsController extends GetxController {
  initialData();
  goToCart();
  addItems(String items) {}
  removeItems(String items) {}
  getCountItems(String itemsid) {}
}

class ProductdetailsControllerImp extends ProductdetailsController {
  late itemsModel itemsmodel;
  MyServices myServices = Get.find();
  Cartdata cartdata = Cartdata(Get.find());
  int count = 0;
  late StatusRequest statusRequest;
  List color = [
    {'id': '1', 'name': 'RED', 'active': '1'},
    {'id': '2', 'name': 'BLUE', 'active': '0'},
    {'id': '3', 'name': 'Black', 'active': '1'},
  ];
  @override
  void onInit() {
    initialData();
    super.onInit();
  }

  @override
  initialData() async {
    itemsmodel = Get.arguments['itemsmodel'];
    statusRequest = StatusRequest.loading;
    count = await getCountItems(itemsmodel.itemsId!.toString()) ?? 0;
    statusRequest = StatusRequest.success;
    update();
  }

  onAdd() async {
    statusRequest = StatusRequest.loading;
    await addItems(itemsmodel.itemsId.toString());
    statusRequest = StatusRequest.success;
    count++;
    update();
  }

  onRemove() async {
    if (count > 0) {
      statusRequest = StatusRequest.loading;
      await removeItems(itemsmodel.itemsId.toString());
      statusRequest = StatusRequest.success;
      count--;
    }
    update();
  }

  @override
  goToCart() async {
    CartControllerImp cartControllerImp = Get.find();
    cartControllerImp.refereshPage();
    Get.toNamed(AppRoute.cartscreen);
  }

  @override
  addItems(itemsid) async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await cartdata.addcart(
      myServices.sharedPref.getString("id")!,
      itemsid,
    );
    print('===== $response =====');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        CustomSnackBar.show(
          'item add to cart',
          Icons.add_shopping_cart_rounded,
        );
        update();
      } else {
        statusRequest = StatusRequest.failure;
        update();
      }
    }
    update();
  }

  @override
  removeItems(itemsid) async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await cartdata.deletecart(
      myServices.sharedPref.getString("id")!,
      itemsid,
    );
    print('===== $response =====');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        CustomSnackBar.show(
          'item delete from cart',
          Icons.remove_shopping_cart_rounded,
        );
        update();
      } else {
        statusRequest = StatusRequest.failure;
        update();
      }
    }
    update();
  }

  @override
  getCountItems(itemsid) async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await cartdata.getCount(
      myServices.sharedPref.getString("id")!,
      itemsid,
    );

    print('===== $response =====');

    statusRequest = handelingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        int countItems = 0;
        countItems = int.tryParse(response['data'].toString()) ?? 0;
        return countItems;
      } else {
        statusRequest = StatusRequest.failure;
      }
    }

    update();
  }
}
