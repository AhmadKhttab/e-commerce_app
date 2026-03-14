import 'package:e_commerce_app/core/class/crud.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';

class offersData {
  Crud crud;

  offersData(this.crud);

  getData() async {
    var response = await crud.postData(Applink.offers, {});
    return response.fold((l) => l, (r) => r);
  }
}
