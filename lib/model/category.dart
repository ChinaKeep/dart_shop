class CategoryBigModel {
  late String mallCategoryId;
  late String mallCategoryName;
  late List<BxMallSubDto> bxMallSubDto;
  Null comments;
  String image;

  CategoryBigModel({
    required this.mallCategoryId,
    required this.mallCategoryName,
    required this.bxMallSubDto,
    this.comments,
    required this.image,
  });

  factory CategoryBigModel.fromJson(Map<String, dynamic> json) {
    final subList = json['bxMallSubDto'] as List<dynamic>? ?? [];
    return CategoryBigModel(
      mallCategoryId: json['mallCategoryId']?.toString() ?? '',
      mallCategoryName: json['mallCategoryName']?.toString() ?? '',
      bxMallSubDto: subList.map((e) => BxMallSubDto.fromJson(e as Map<String, dynamic>)).toList(),
      comments: json['comments'],
      image: json['image']?.toString() ?? '',
    );
  }
}

class CategoryBigListModel {
  late List<CategoryBigModel> categoryBigList;

  CategoryBigListModel({required this.categoryBigList});

  factory CategoryBigListModel.fromJson(List<dynamic> json) {
    List<CategoryBigModel> categoryBigList = json
        .map((item) => CategoryBigModel.fromJson(item as Map<String, dynamic>))
        .toList();
    return CategoryBigListModel(categoryBigList: categoryBigList);
  }
}

class BxMallSubDto {
  late String mallSubId;
  late String mallCategoryId;
  late String mallSubName;
  Null comments;

  BxMallSubDto({
    required this.mallSubId,
    required this.mallCategoryId,
    required this.mallSubName,
    this.comments,
  });

  factory BxMallSubDto.fromJson(Map<String, dynamic> json) {
    return BxMallSubDto(
      mallSubId: json['mallSubId'],
      mallCategoryId: json['mallCategoryId'],
      mallSubName: json['mallSubName'],
      comments: json['comments'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'mallSubId': mallSubId,
      'mallCategoryId': mallCategoryId,
      'mallSubName': mallSubName,
      'comments': comments,
    };
  }
}
