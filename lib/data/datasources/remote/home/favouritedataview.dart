import 'package:e_commerce_app/core/class/crud.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';

class Favouritedataview {
  Crud crud;

  Favouritedataview(this.crud);

  getData(String userid) async {
    var response = await crud.postData(Applink.viewfav, {'id': userid});
    return response.fold((l) => l, (r) => r);
  }

  deleteData(String favid) async {
    var response = await crud.postData(Applink.deletefromfavroite, {
      'id': favid,
    });
    return response.fold((l) => l, (r) => r);
  }
}
