/// 分类商品列表接口响应
class CategoryGoodsListModel {
  late String code;
  late String message;
  late List<CategoryListData> data;

  /// 默认响应（截图数据）
  static CategoryGoodsListModel get defaultResponse => CategoryGoodsListModel(
    code: CategoryGoodsListModel.defaultCode,
    message: CategoryGoodsListModel.defaultMessage,
    data: CategoryListData.defaultList,
  );

  static const String defaultCode = '0';
  static const String defaultMessage = 'success';

  CategoryGoodsListModel({
    required this.code,
    required this.message,
    required this.data,
  });

  factory CategoryGoodsListModel.fromJson(Map<String, dynamic> json) {
    final dataList = json['data'] as List<dynamic>? ?? [];
    return CategoryGoodsListModel(
      code: json['code']?.toString() ?? defaultCode,
      message: json['message']?.toString() ?? defaultMessage,
      data: dataList.isEmpty
          ? CategoryListData.defaultList
          : dataList
                .map(
                  (e) => CategoryListData.fromJson(e as Map<String, dynamic>),
                )
                .toList(),
    );
  }
}

/// 分类下的单个商品
class CategoryListData {
  late String goodsId;
  late String goodsName;
  late String image;
  late double presentPrice;
  late double oriPrice;

  /// 默认商品（截图第一条）
  static CategoryListData get defaultItem => CategoryListData(
    goodsId: defaultGoodsId,
    goodsName: defaultGoodsName,
    image: defaultImage,
    presentPrice: defaultPresentPrice,
    oriPrice: defaultOriPrice,
  );

  static const String defaultGoodsId = '035b55e444db4d308fd963543c7d884f';
  static const String defaultGoodsName = '京宫二锅头56°100ml';
  static const String defaultImage =
      'http://images.baixingliangfan.cn/compressedPic/20190118101813_9360.jpg';
  static const double defaultPresentPrice = 3.00;
  static const double defaultOriPrice = 3.30;

  /// 截图中的全部默认列表数据
  static List<CategoryListData> get defaultList => [
    CategoryListData(
      goodsId: '035b55e444db4d308fd963543c7d884f',
      goodsName: '京宫二锅头56°100ml',
      image:
          'http://images.baixingliangfan.cn/compressedPic/20190118101813_9360.jpg',
      presentPrice: 3.00,
      oriPrice: 3.30,
    ),
    CategoryListData(
      goodsId: '6a848f6247354455b4fa0f4a48e2ac4a',
      goodsName: '陈酿原浆酒52°500ml',
      image:
          'http://images.baixingliangfan.cn/compressedPic/20190118101813_9360.jpg',
      presentPrice: 9.90,
      oriPrice: 9.90,
    ),
    CategoryListData(
      goodsId: '6a848f6247354455b4fa0f4a48e2ac4b',
      goodsName: '鹿邑大曲46°450ml(精制)',
      image:
          'http://images.baixingliangfan.cn/compressedPic/20190118101813_9360.jpg',
      presentPrice: 9.90,
      oriPrice: 10.89,
    ),
    CategoryListData(
      goodsId: '6a848f6247354455b4fa0f4a48e2ac4c',
      goodsName: '中粮白酒浓香42°250ml',
      image:
          'http://images.baixingliangfan.cn/compressedPic/20190118101813_9360.jpg',
      presentPrice: 10.00,
      oriPrice: 11.00,
    ),
  ];

  CategoryListData({
    required this.goodsId,
    required this.goodsName,
    required this.image,
    required this.presentPrice,
    required this.oriPrice,
  });

  factory CategoryListData.fromJson(Map<String, dynamic> json) {
    return CategoryListData(
      goodsId: json['goodsId']?.toString() ?? defaultGoodsId,
      goodsName: json['goodsName']?.toString() ?? defaultGoodsName,
      image: json['image']?.toString() ?? defaultImage,
      presentPrice: (json['presentPrice'] is num)
          ? (json['presentPrice'] as num).toDouble()
          : defaultPresentPrice,
      oriPrice: (json['oriPrice'] is num)
          ? (json['oriPrice'] as num).toDouble()
          : defaultOriPrice,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'goodsId': goodsId,
      'goodsName': goodsName,
      'image': image,
      'presentPrice': presentPrice,
      'oriPrice': oriPrice,
    };
  }
}
