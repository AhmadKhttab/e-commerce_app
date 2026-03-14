class favouritemodel {
  int? favouriteId;
  int? favouriteUsers;
  int? favouriteItems;
  int? itemsId;
  String? itemsName;
  String? itemsNameAr;
  String? itemsDesc;
  String? itemsDescAr;
  String? itemsImage;
  int? itemsCount;
  int? itemsActive;
  int? itemsPrice;
  int? itemsDiscount;
  String? itemsDatetime;
  int? itemsCategories;
  int? userId;

  favouritemodel({
    this.favouriteId,
    this.favouriteUsers,
    this.favouriteItems,
    this.itemsId,
    this.itemsName,
    this.itemsNameAr,
    this.itemsDesc,
    this.itemsDescAr,
    this.itemsImage,
    this.itemsCount,
    this.itemsActive,
    this.itemsPrice,
    this.itemsDiscount,
    this.itemsDatetime,
    this.itemsCategories,
    this.userId,
  });

  favouritemodel.fromJson(Map<String, dynamic> json) {
    favouriteId = int.tryParse(json['favourite_id'].toString());
    favouriteUsers = int.tryParse(json['favourite_users'].toString());
    favouriteItems = int.tryParse(json['favourite_items'].toString());
    itemsId = int.tryParse(json['items_id'].toString());

    itemsName = json['items_name'];
    itemsNameAr = json['items_name_ar'];
    itemsDesc = json['items_desc'];
    itemsDescAr = json['items_desc_ar'];
    itemsImage = json['items_image'];

    itemsCount = int.tryParse(json['items_count'].toString());
    itemsActive = int.tryParse(json['items_active'].toString());
    itemsPrice = int.tryParse(json['items_price'].toString());
    itemsDiscount = int.tryParse(json['items_discount'].toString());
    itemsCategories = int.tryParse(json['items_categories'].toString());
    userId = int.tryParse(json['user_id'].toString());

    itemsDatetime = json['items_datetime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['favourite_id'] = favouriteId;
    data['favourite_users'] = favouriteUsers;
    data['favourite_items'] = favouriteItems;
    data['items_id'] = itemsId;
    data['items_name'] = itemsName;
    data['items_name_ar'] = itemsNameAr;
    data['items_desc'] = itemsDesc;
    data['items_desc_ar'] = itemsDescAr;
    data['items_image'] = itemsImage;
    data['items_count'] = itemsCount;
    data['items_active'] = itemsActive;
    data['items_price'] = itemsPrice;
    data['items_discount'] = itemsDiscount;
    data['items_datetime'] = itemsDatetime;
    data['items_categories'] = itemsCategories;
    data['user_id'] = userId;
    return data;
  }
}
