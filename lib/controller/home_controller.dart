// ignore_for_file: avoid_print, override_on_non_overriding_member, overridden_fields, annotate_overrides

import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/function/handelingdata.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:e_commerce_app/data/datasources/remote/home/homedata.dart';
import 'package:e_commerce_app/data/model/itemsmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class HomeController extends searchController {
  getData() {}
  initialData() {}
  goToitems(List categories, int selectedindex, String categoryid) {}
  goToItemsProductDetails(itemsModel itemsmodel) {}
}

class HomeControllerImp extends HomeController {
  MyServices myServices = Get.find();
  String? username;
  String? id;
  String titleHomeCard = "";
  String bodyHomeCard = "";
  String timeHomeCard = "";
  @override
  StatusRequest statusRequest = StatusRequest.none;
  HomeData homeData = HomeData(Get.find());
  List<dynamic> categories = [];
  List<dynamic> items = [];
  List homeCard = [];

  @override
  getData() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await homeData.getData();
    print('===== $response =====');

    if (response == null) {
      statusRequest = StatusRequest.serverFailure;
      update();
      return;
    }

    statusRequest = handelingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        final cat = response['categories'];
        if (cat?['status'] == 'success' && cat?['data'] is List) {
          categories.addAll(cat['data']);
        }

        final it = response['items'];
        if (it?['status'] == 'success' && it?['data'] is List) {
          items.addAll(it['data']);
        } else {
          items = [];
        }

        final hc = response['home_card'];
        if (hc?['status'] == 'success' && hc?['data'] is List) {
          homeCard.addAll(hc['data']);
        }

        if (homeCard.isNotEmpty) {
          titleHomeCard = homeCard[0]['home_card_title']?.toString() ?? "";
          bodyHomeCard = homeCard[0]['home_card_body']?.toString() ?? "";
          timeHomeCard = homeCard[0]['home_card_time']?.toString() ?? "";
        }
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  initialData() {
    username = myServices.sharedPref.getString('username');
    id = myServices.sharedPref.getString('id');
  }

  @override
  goToItems(categories, selectedindex, categoryid) {
    Get.toNamed(
      AppRoute.itemsscreen,
      arguments: {
        'categories': categories,
        'selectedindex': selectedindex,
        'categoryid': categoryid,
      },
    );
  }

  @override
  void onInit() {
    search = TextEditingController();
    initialData();
    getData();
    super.onInit();
  }

  @override
  goToItemsProductDetails(itemsmodel) {
    Get.toNamed(
      AppRoute.Productdetailsscreen,
      arguments: {'itemsmodel': itemsmodel},
    );
  }
}

class searchController extends GetxController {
  TextEditingController? search;
  bool isSearch = false;
  List<itemsModel> dataSearch = [];
  late StatusRequest statusRequest;
  HomeData homeData = HomeData(Get.find());
  @override
  checkSearch(val) {
    if (val == "") {
      statusRequest = StatusRequest.none;
      isSearch = false;
    } else {
      isSearch = true;
    }
    update();
  }

  goToNotifications() {
    Get.toNamed(AppRoute.notificationsscreen);
  }

  @override
  onSearch() {
    isSearch = true;
    // getDataSearch();
    update();
  }

  @override
  goToFavourite() {
    Get.toNamed(AppRoute.favouritescreen);
  }

  @override
  getDataSearch() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await homeData.searchData(search!.text);
    print('===== $response =====');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        List dataResponse = response["data"];
        dataSearch.addAll(dataResponse.map((e) => itemsModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }
}
