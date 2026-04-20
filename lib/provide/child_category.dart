import 'package:flutter/material.dart';
import '../model/category.dart';

class ChildCategory with ChangeNotifier {
  List<BxMallSubDto> childCategoryList = [];
  int childIndex = 0; //子类索引
  String categoryId = '4'; //大类ID
  String subcategoryId = ''; //小类ID
  int page = 1; //列表页数
  getchildCategory(List<BxMallSubDto> list, String categoryId) {
    page = 1;
    childIndex = 0; //清零
    this.categoryId = categoryId;
    BxMallSubDto all = BxMallSubDto(
      mallSubId: '00',
      mallSubName: '全部',
      mallCategoryId: '',
      comments: null,
    );
    childCategoryList = [all, ...list];
    notifyListeners();
  }

  //改变子类索引
  changeChildIndex(int index, String subCategoryId) {
    page = 1; //切换子类时重置页数
    childIndex = index;
    this.subcategoryId = subCategoryId;
    notifyListeners();
  }

  //增加page的方法
  addPage() {
    page++;
  }
}
