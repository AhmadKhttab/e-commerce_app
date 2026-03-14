// ignore_for_file: non_constant_identifier_names

import 'package:e_commerce_app/core/class/crud.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';

class itemsData {
  Crud crud;
  itemsData(this.crud);
  getData(String userid, String categoriesid) async {
    var response = await crud.postData(Applink.items, {
      "usersid": userid.toString(),
      "id": categoriesid.toString(),
    });
    return response.fold((l) => l, (r) => r);
  }
}
