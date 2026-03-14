import 'package:e_commerce_app/core/class/crud.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';

class PendingordersData {
  Crud crud;

  PendingordersData(this.crud);

  getData(String userid) async {
    var response = await crud.postData(Applink.pending, {"id": userid});
    return response.fold((l) => l, (r) => r);
  }

  deleteData(String ordersid) async {
    var response = await crud.postData(Applink.ordersdelete, {"id": ordersid});
    return response.fold((l) => l, (r) => r);
  }
}
