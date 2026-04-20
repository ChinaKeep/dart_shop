import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../model/cardInfo.dart';

class CardProvide with ChangeNotifier {
  String cardString = '[]';
  List<CartInfoModel> cardList = [];
  double allPrice = 0; //总价格
  int allGoodsCount = 0; //商品总数量
  bool isAllCheck = true; //是否全选

  save(goodsId, googsName, int count, price, images) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    cardString = prefs.getString('cardInfo') ?? '[]';
    final decoded = json.decode(cardString) as List<dynamic>? ?? [];
    List<Map<String, dynamic>> tempList = decoded
        .map((e) => Map<String, dynamic>.from(e as Map<dynamic, dynamic>))
        .toList();
    // 用本地数据同步 cardList，避免 cardList 为空时 cardList[ival] 越界
    cardList = tempList.map((e) => CartInfoModel.fromJson(e)).toList();

    bool isHave = false;
    int ival = 0;
    tempList.forEach((element) {
      if (element['goodsId'] == goodsId) {
        tempList[ival]['count'] = (element['count'] as int) + count;
        cardList[ival].count += count;
        isHave = true;
      }
      ival++;
    });
    if (!isHave) {
      Map<String, dynamic> newGoods = {
        'goodsId': goodsId,
        'goodsName': googsName,
        'count': count,
        'price': price,
        'images': images,
        'isCheck': true,
      };
      tempList.add(newGoods);
      cardList.add(CartInfoModel.fromJson(newGoods));
    }
    prefs.setString('cardInfo', json.encode(tempList));
    await getCordInfo();
  }

  //清空购物车
  remove() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove('cardInfo');
    print('购物车清空成功');
    cardString = '[]';
    cardList = []; //清空数据模型
    notifyListeners();
  }

  getCordInfo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    cardString = prefs.getString('cardInfo') ?? '';
    cardList = [];
    if (cardString == null || cardString == '') {
      cardList = [];
    } else {
      final decoded = json.decode(cardString) as List<dynamic>? ?? [];
      allPrice = 0;
      allGoodsCount = 0;
      List<Map> tempList = decoded
          .map((e) => Map<String, dynamic>.from(e as Map<dynamic, dynamic>))
          .toList();
      tempList.forEach((item) {
        if (item['isCheck'] == true) {
          allPrice += (item['count'] as int) * (item['price'] as num);
          allGoodsCount += item['count'] as int;
        } else {
          isAllCheck = false; //如果有一个不勾选了，就不是全选了
        }
      });

      for (final item in decoded) {
        cardList.add(
          CartInfoModel.fromJson(
            Map<String, dynamic>.from(item as Map<dynamic, dynamic>),
          ),
        );
      }
    }
    notifyListeners();
  }

  /// 根据当前 cardList 重新计算总价和总数量（仅统计勾选项），并刷新 UI
  void updateAllPrice() {
    allPrice = 0;
    allGoodsCount = 0;
    for (final item in cardList) {
      if (item.isCheck) {
        allPrice += item.count * item.price;
        allGoodsCount += item.count;
      }
    }
    notifyListeners();
  }

  /// 更新某商品的勾选状态并持久化，然后刷新总价
  void updateItemCheck(String goodsId, bool isCheck) async {
    for (final item in cardList) {
      if (item.goodsId == goodsId) {
        item.isCheck = isCheck;
        break;
      }
    }
    final tempList = cardList.map((e) => e.toJson()).toList();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('cardInfo', json.encode(tempList));
    updateAllPrice();
  }

  //删除购物车单个商品
  deleteOneGoods(String goodsId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    cardString = prefs.getString('cardInfo') ?? '[]';
    List<Map> tempList = (json.decode(cardString) as List).cast();
    int tempIndex = 0;
    int deleteIndex = 0;
    tempList.forEach((item) {
      if (item['goodsId'] == goodsId) {
        // tempIndex = tempList.indexOf(item);
        deleteIndex = tempIndex;
      }
      tempIndex++;
    });
    tempList.removeAt(deleteIndex);
    cardString = json.encode(tempList).toString();
    prefs.setString('cardInfo', cardString);
    //删除成功后，刷新列表
    getCordInfo();
    notifyListeners();
  }

  //点击全选按钮事件
  changeAllCheckBtnState(bool isCheck) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    cardString = prefs.getString('cardInfo') ?? '[]';
    List<Map> tempList = (json.decode(cardString) as List).cast();
    List<Map> newList = [];
    tempList.forEach((item) {
      item['isCheck'] = isCheck;
      newList.add(item);
    });
    cardString = json.encode(newList).toString();
    await prefs.setString('cardInfo', cardString);
    getCordInfo();
  }

  addOrReduceAction(var cartItem, String todo) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    cardString = prefs.getString('cardInfo') ?? '[]';
    List<Map> tempList = (json.decode(cardString) as List).cast();
    int tempIndex = 0;
    int changeIndex = 0;
    tempList.forEach((item) {
      if (item['goodsId'] == cartItem.goodsId) {
        changeIndex = tempIndex;
      }
      tempIndex++;
    });
    if (todo == 'add') {
      tempList[changeIndex]['count'] = tempList[changeIndex]['count'] + 1;
    } else if (todo == 'reduce') {
      if (tempList[changeIndex]['count'] > 1) {
        tempList[changeIndex]['count'] = tempList[changeIndex]['count'] - 1;
      } else {
        tempList.removeAt(changeIndex);
      }
    }
    cardString = json.encode(tempList).toString();
    prefs.setString('cardInfo', cardString);
    getCordInfo();
  }
}
