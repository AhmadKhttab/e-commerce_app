import 'package:e_commerce_app/core/class/crud.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';

class Notficationsdata {
  Crud crud;

  Notficationsdata(this.crud);

  getData(String usersid) async {
    var response = await crud.postData(Applink.notifications, {
      "usersid": usersid,
    });
    return response.fold((l) => l, (r) => r);
  }
}
