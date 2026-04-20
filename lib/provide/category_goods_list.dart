import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:easy_refresh/easy_refresh.dart';
import '../model/category_goods.dart';
import '../service/service_method.dart';

class CategoryGoodsListProvide with ChangeNotifier {
  List<CategoryListData> goodsList = [];
  int page = 1;
  bool hasMore = true;

  /// 点击大类/子类时更换商品列表（替换）
  void setGoodsList(List<CategoryListData> list) {
    goodsList = list;
    notifyListeners();
  }

  /// 从接口加载商品列表，支持刷新和上拉加载
  /// [categoryId] [categorySubId] 由 ChildCategory 自动取值，调用时传入
  /// 返回 [IndicatorResult] 用于 EasyRefresh.finishLoad
  Future<IndicatorResult> loadGoodsList({
    required bool isRefresh,
    required String categoryId,
    required String categorySubId,
  }) async {
    if (isRefresh) page = 1;
    var data = {'categoryId': categoryId, 'categorySubId': categorySubId, 'page': page};
    var value = await request('getMallGoods', defaultFormData: data);
    if (value == null) {
      if (isRefresh) {
        goodsList = CategoryListData.defaultList;
        notifyListeners();
      }
      return IndicatorResult.fail;
    }
    try {
      var json = jsonDecode(value.toString());
      var res = CategoryGoodsListModel.fromJson(json);
      if (isRefresh) {
        goodsList = res.data;
      } else {
        goodsList.addAll(res.data);
        page++;
      }
      hasMore = res.data.length >= 10;
      notifyListeners();
      return hasMore ? IndicatorResult.success : IndicatorResult.noMore;
    } catch (e) {
      if (isRefresh) {
        goodsList = CategoryListData.defaultList;
        notifyListeners();
      }
      return IndicatorResult.fail;
    }
  }
}
