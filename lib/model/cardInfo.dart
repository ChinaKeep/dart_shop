class CartInfoModel {
  String goodsId;
  String goodsName;
  int count;
  double price;
  String images;
  bool isCheck;

  CartInfoModel({
    required this.goodsId,
    required this.goodsName,
    required this.count,
    required this.price,
    required this.images,
    required this.isCheck,
  });

  CartInfoModel.fromJson(Map<String, dynamic> json)
    : goodsId = (json['goodsId'] as String?) ?? '',
      goodsName = (json['goodsName'] as String?) ?? '',
      count = (json['count'] as int?) ?? 0,
      price = (json['price'] as num?)?.toDouble() ?? 0.0,
      images = (json['images'] as String?) ?? '',
      isCheck = (json['isCheck'] as bool?) ?? false;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['goodsId'] = this.goodsId;
    data['goodsName'] = this.goodsName;
    data['count'] = this.count;
    data['price'] = this.price;
    data['images'] = this.images;
    data['isCheck'] = this.isCheck;
    return data;
  }
}
