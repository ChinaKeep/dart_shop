import 'package:flutter/material.dart';
import '../service/service_method.dart';
import '../model/details.dart';
import '../model/category_goods.dart';
import 'dart:convert';

class DetailsInfoProvide with ChangeNotifier {
  String detailsInfo = '正在获取数据';
  DetailsModel? goodsInfo;

  bool isLeft = true;
  bool isRight = false;

  //tabbar的切换逻辑
  changeLeftAndRight(String changeState) {
    if (changeState == 'left') {
      isLeft = true;
      isRight = false;
    } else {
      isLeft = false;
      isRight = true;
    }
    notifyListeners();
  }

  /// [fallbackItem] 来自分类列表（category_goods），接口异常时用其兜底展示
  getGoodsInfo(String id, {CategoryListData? fallbackItem}) async {
    var formData = {'goodId': id};
    var value = await request('getGoodDetailById', defaultFormData: formData);
    if (value == null) {
      if (fallbackItem != null) {
        goodsInfo = DetailsModel.fromCategoryListData(fallbackItem);
        detailsInfo = '详情接口异常，已显示列表数据';
      } else {
        goodsInfo = DetailsModel.defaultFor(id);
        detailsInfo = '数据加载异常，已显示默认信息';
      }
      notifyListeners();
      return;
    }
    try {
      var json = value is String ? jsonDecode(value) : value;
      goodsInfo = DetailsModel.fromJson(json);
      detailsInfo = '获取数据成功';
      notifyListeners();
    } catch (e) {
      if (fallbackItem != null) {
        goodsInfo = DetailsModel.fromCategoryListData(fallbackItem);
        detailsInfo = '数据解析异常，已显示列表数据';
      } else {
        goodsInfo = DetailsModel.defaultFor(id);
        detailsInfo = '数据解析异常，已显示默认信息';
      }
      notifyListeners();
    }
  }
}
