// ignore_for_file: override_on_non_overriding_member

import 'package:e_commerce_app/controller/home_controller.dart';
import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/function/handelingdata.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:e_commerce_app/data/datasources/remote/home/itemsdata.dart';
import 'package:e_commerce_app/data/model/itemsmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class ItemsController extends GetxController {
  initilaData();
  changeCategories(int val, String catval);
  getItemsData(String userid, String categoryid);
  goToItemsProductDetails(itemsModel itemsmodel);
  goToFavourite() {}
}

class ItemsControllerImp extends searchController {
  List categories = [];
  List data = [];
  String? catid;
  int? selectedindex;
  itemsData itemsdata = itemsData(Get.find());
  @override
  StatusRequest statusRequest = StatusRequest.none;
  MyServices myservices = Get.find();
  String deliveryTime = "";
  @override
  void onInit() {
    search = TextEditingController();
    initilaData();
    super.onInit();
  }

  @override
  initilaData() {
    deliveryTime = myservices.sharedPref.getString("delivery_time") ?? "";
    final args = Get.arguments;
    if (args != null) {
      categories = args['categories'] ?? [];
      selectedindex = args['selectedindex'] ?? 0;
      catid = args['categoryid']?.toString() ?? "0";
    } else {
      categories = [];
      selectedindex = 0;
      catid = "0";
    }

    String userid = myservices.sharedPref.getString('id') ?? "0";
    getItemsData(userid, catid!);
  }

  @override
  changeCategories(val, catval) {
    selectedindex = val;
    catid = catval.toString();
    getItemsData(myservices.sharedPref.getString('id')!, catid!);
    update();
  }

  @override
  getItemsData(userid, categoryid) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await itemsdata.getData(
      myservices.sharedPref.getString('id')!,
      categoryid,
    );
    print('======== $response ========');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        data.addAll(response['data']);
        update();
      } else {
        StatusRequest.failure;
        update();
        return;
      }
    }
    update();
  }

  @override
  goToItemsProductDetails(itemsmodel) {
    Get.toNamed(
      AppRoute.Productdetailsscreen,
      arguments: {'itemsmodel': itemsmodel},
    );
  }

  @override
  goToFavourite() {
    Get.toNamed(AppRoute.favouritescreen);
  }
}
