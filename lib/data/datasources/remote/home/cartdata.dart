import 'package:e_commerce_app/core/class/crud.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';

class Cartdata {
  Crud crud;

  Cartdata(this.crud);

  addcart(String userid, String itemsid) async {
    var response = await crud.postData(Applink.addcart, {
      "usersid": userid,
      "itemsid": itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }

  deletecart(String userid, String itemsid) async {
    var response = await crud.postData(Applink.removecart, {
      "usersid": userid,
      "itemsid": itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }

  getCount(String userid, String itemsid) async {
    var response = await crud.postData(Applink.getcount, {
      "userid": userid,
      "itemsid": itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }

  viewcart(String userid) async {
    var response = await crud.postData(Applink.viewcart, {"userid": userid});
    return response.fold((l) => l, (r) => r);
  }

  checkcuppon(String cupponname) async {
    var response = await crud.postData(Applink.checkcuppon, {
      "cupponname": cupponname,
    });
    return response.fold((l) => l, (r) => r);
  }
}
