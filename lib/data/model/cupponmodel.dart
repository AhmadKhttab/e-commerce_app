class cupponModel {
  String? cupponId;
  String? cupponName;
  String? cupponCount;
  String? cupponDiscount;
  String? cupponExpiredate;

  cupponModel({
    this.cupponId,
    this.cupponName,
    this.cupponCount,
    this.cupponDiscount,
    this.cupponExpiredate,
  });

  cupponModel.fromJson(Map<String, dynamic> json) {
    cupponId = json['cuppon_id'];
    cupponName = json['cuppon_name'];
    cupponCount = json['cuppon_count'];
    cupponDiscount = json['cuppon_discount'];
    cupponExpiredate = json['cuppon_expiredate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cuppon_id'] = this.cupponId;
    data['cuppon_name'] = this.cupponName;
    data['cuppon_count'] = this.cupponCount;
    data['cuppon_discount'] = this.cupponDiscount;
    data['cuppon_expiredate'] = this.cupponExpiredate;
    return data;
  }
}
