// ignore_for_file: avoid_print

import 'package:e_commerce_app/controller/home_controller.dart';
import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/function/handelingdata.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:e_commerce_app/data/datasources/remote/home/offersdata.dart';
import 'package:e_commerce_app/data/model/itemsmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class OffersController extends searchController {
  Future<void> getData();
}

class OffersControllerImp extends OffersController {
  final MyServices myServices = Get.find();
  final offersData offersdata = offersData(Get.find());

  StatusRequest statusRequest = StatusRequest.none;
  final List<itemsModel> data = [];

  @override
  Future<void> getData() async {
    statusRequest = StatusRequest.loading;
    update();

    final response = await offersdata.getData();
    print('===== $response =====');

    statusRequest = handelingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        data.clear();
        final List listdata2 = response['data'] ?? [];
        data.addAll(listdata2.map((e) => itemsModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    search = TextEditingController();
    super.onInit();
    getData();
  }

  goToItemsProductDetails(itemsmodel) {
    Get.toNamed(AppRoute.offersscreen, arguments: {'itemsmodel': itemsmodel});
  }
}
