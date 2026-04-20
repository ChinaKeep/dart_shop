import 'category_goods.dart';

class DetailsModel {
  String code;
  String message;
  DetailsGoodsData? data;

  DetailsModel({required this.code, required this.message, this.data});

  DetailsModel.fromJson(Map<String, dynamic> json)
    : code = (json['code'] as String?) ?? '',
      message = (json['message'] as String?) ?? '',
      data = json['data'] != null
          ? DetailsGoodsData.fromJson(json['data'] as Map<String, dynamic>)
          : null;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }

  /// 接口异常时返回的默认数据，便于页面仍能展示占位内容
  factory DetailsModel.defaultFor(String goodsId) {
    return DetailsModel(
      code: '-1',
      message: '接口异常，已显示默认数据',
      data: DetailsGoodsData(
        goodInfo: GoodInfo.defaultFor(goodsId),
        goodComments: [],
        advertesPicture: null,
      ),
    );
  }

  /// 接口异常时用分类列表的商品数据兜底（列表里能访问到的真实数据）
  factory DetailsModel.fromCategoryListData(CategoryListData item) {
    return DetailsModel(
      code: '-1',
      message: '详情接口异常，已显示列表数据',
      data: DetailsGoodsData(
        goodInfo: GoodInfo.fromCategoryListData(item),
        goodComments: [],
        advertesPicture: null,
      ),
    );
  }
}

class DetailsGoodsData {
  GoodInfo? goodInfo;
  List<GoodComments> goodComments;
  AdvertesPicture? advertesPicture;

  DetailsGoodsData({
    this.goodInfo,
    this.goodComments = const [],
    this.advertesPicture,
  });

  DetailsGoodsData.fromJson(Map<String, dynamic> json)
    : goodInfo = json['goodInfo'] != null
          ? GoodInfo.fromJson(json['goodInfo'] as Map<String, dynamic>)
          : null,
      goodComments =
          (json['goodComments'] as List<dynamic>?)
              ?.map((v) => GoodComments.fromJson(v as Map<String, dynamic>))
              .toList() ??
          [],
      advertesPicture = json['advertesPicture'] != null
          ? AdvertesPicture.fromJson(
              json['advertesPicture'] as Map<String, dynamic>,
            )
          : null;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (goodInfo != null) {
      data['goodInfo'] = goodInfo!.toJson();
    }
    data['goodComments'] = goodComments.map((v) => v.toJson()).toList();
    if (advertesPicture != null) {
      data['advertesPicture'] = advertesPicture!.toJson();
    }
    return data;
  }
}

class GoodInfo {
  String image5;
  int amount;
  String image3;
  String image4;
  String goodsId;
  String isOnline;
  String image1;
  String image2;
  String goodsSerialNumber;
  double oriPrice;
  double presentPrice;
  String comPic;
  int state;
  String shopId;
  String goodsName;
  String goodsDetail;

  GoodInfo({
    required this.image5,
    required this.amount,
    required this.image3,
    required this.image4,
    required this.goodsId,
    required this.isOnline,
    required this.image1,
    required this.image2,
    required this.goodsSerialNumber,
    required this.oriPrice,
    required this.presentPrice,
    required this.comPic,
    required this.state,
    required this.shopId,
    required this.goodsName,
    required this.goodsDetail,
  });

  /// 接口异常（如 451）时使用的默认商品信息
  factory GoodInfo.defaultFor(String goodsId) {
    return GoodInfo(
      image5: '',
      amount: 0,
      image3: '',
      image4: '',
      goodsId: goodsId,
      isOnline: '0',
      image1: '',
      image2: '',
      goodsSerialNumber: '',
      oriPrice: 0.0,
      presentPrice: 0.0,
      comPic: '',
      state: 0,
      shopId: '',
      goodsName: '暂无详情（数据加载异常）',
      goodsDetail: '当前无法加载该商品详情，请稍后重试。',
    );
  }

  /// 用分类列表项（category_goods 的 CategoryListData）构造，详情接口异常时兜底
  factory GoodInfo.fromCategoryListData(CategoryListData item) {
    return GoodInfo(
      image5: item.image,
      amount: 0,
      image3: item.image,
      image4: item.image,
      goodsId: item.goodsId,
      isOnline: '0',
      image1: item.image,
      image2: item.image,
      goodsSerialNumber: '',
      oriPrice: item.oriPrice,
      presentPrice: item.presentPrice,
      comPic: item.image,
      state: 0,
      shopId: '',
      goodsName: item.goodsName,
      goodsDetail: '详情加载异常，以上为列表数据。',
    );
  }

  GoodInfo.fromJson(Map<String, dynamic> json)
    : image5 = (json['image5'] as String?) ?? '',
      amount = (json['amount'] as int?) ?? 0,
      image3 = (json['image3'] as String?) ?? '',
      image4 = (json['image4'] as String?) ?? '',
      goodsId = (json['goodsId'] as String?) ?? '',
      isOnline = (json['isOnline'] as String?) ?? '',
      image1 = (json['image1'] as String?) ?? '',
      image2 = (json['image2'] as String?) ?? '',
      goodsSerialNumber = (json['goodsSerialNumber'] as String?) ?? '',
      oriPrice = (json['oriPrice'] as num?)?.toDouble() ?? 0.0,
      presentPrice = (json['presentPrice'] as num?)?.toDouble() ?? 0.0,
      comPic = (json['comPic'] as String?) ?? '',
      state = (json['state'] as int?) ?? 0,
      shopId = (json['shopId'] as String?) ?? '',
      goodsName = (json['goodsName'] as String?) ?? '',
      goodsDetail = (json['goodsDetail'] as String?) ?? '';

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['image5'] = image5;
    data['amount'] = amount;
    data['image3'] = image3;
    data['image4'] = image4;
    data['goodsId'] = goodsId;
    data['isOnline'] = isOnline;
    data['image1'] = image1;
    data['image2'] = image2;
    data['goodsSerialNumber'] = goodsSerialNumber;
    data['oriPrice'] = oriPrice;
    data['presentPrice'] = presentPrice;
    data['comPic'] = comPic;
    data['state'] = state;
    data['shopId'] = shopId;
    data['goodsName'] = goodsName;
    data['goodsDetail'] = goodsDetail;
    return data;
  }
}

class GoodComments {
  int sCORE;
  String comments;
  String userName;
  int discussTime;

  GoodComments({
    required this.sCORE,
    required this.comments,
    required this.userName,
    required this.discussTime,
  });

  GoodComments.fromJson(Map<String, dynamic> json)
    : sCORE = (json['SCORE'] as int?) ?? 0,
      comments = (json['comments'] as String?) ?? '',
      userName = (json['userName'] as String?) ?? '',
      discussTime = (json['discussTime'] as int?) ?? 0;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['SCORE'] = sCORE;
    data['comments'] = comments;
    data['userName'] = userName;
    data['discussTime'] = discussTime;
    return data;
  }
}

class AdvertesPicture {
  String pICTUREADDRESS;
  String tOPLACE;

  AdvertesPicture({required this.pICTUREADDRESS, required this.tOPLACE});

  AdvertesPicture.fromJson(Map<String, dynamic> json)
    : pICTUREADDRESS = (json['PICTURE_ADDRESS'] as String?) ?? '',
      tOPLACE = (json['TO_PLACE'] as String?) ?? '';

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['PICTURE_ADDRESS'] = pICTUREADDRESS;
    data['TO_PLACE'] = tOPLACE;
    return data;
  }
}
