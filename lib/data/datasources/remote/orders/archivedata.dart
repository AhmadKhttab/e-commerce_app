import 'package:e_commerce_app/core/class/crud.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';

class archiveData {
  Crud crud;

  archiveData(this.crud);

  getData(String id) async {
    var response = await crud.postData(Applink.archive, {"id": id});
    return response.fold((l) => l, (r) => r);
  }

  ratingData(String id, String rating, String comment) async {
    var response = await crud.postData(Applink.rating, {
      "id": id,
      "rating": rating,
      "comment": comment,
    });
    return response.fold((l) => l, (r) => r);
  }
}
