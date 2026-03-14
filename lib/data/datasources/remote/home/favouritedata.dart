import 'package:e_commerce_app/core/class/crud.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';

class Favouritedata {
  Crud crud;
  Favouritedata(this.crud);
  addfav(String userid, String itemsid) async {
    var response = await crud.postData(Applink.addfav, {
      'userid': userid,
      'itemsid': itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }

  removefav(String userid, String itemsid) async {
    var response = await crud.postData(Applink.removefav, {
      'userid': userid,
      'itemsid': itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }
}
