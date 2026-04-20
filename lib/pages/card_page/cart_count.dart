import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../model/cardInfo.dart';
import '../../provide/cart.dart';

class CartCount extends StatelessWidget {
  final CartInfoModel item;

  const CartCount({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 5.0),
      height: ScreenUtil().setHeight(45.0),
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: Colors.black12),
      ),
      child: Row(
        children: [
          Expanded(child: _reduceBtn(context)),
          Expanded(child: _countArea()),
          Expanded(child: _addBtn(context)),
        ],
      ),
    );
  }

  Widget _reduceBtn(BuildContext context) {
    return InkWell(
      onTap: () {
        if (item.count <= 1) return; //小于1 不能在操作
        Provider.of<CardProvide>(
          context,
          listen: false,
        ).save(item.goodsId, item.goodsName, -1, item.price, item.images);
      },
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(right: BorderSide(width: 1, color: Colors.black12)),
        ),
        child: item.count > 1 ? Text('-') : Text(''),
      ),
    );
  }

  Widget _addBtn(BuildContext context) {
    return InkWell(
      onTap: () {
        Provider.of<CardProvide>(
          context,
          listen: false,
        ).save(item.goodsId, item.goodsName, 1, item.price, item.images);
      },
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(left: BorderSide(width: 1, color: Colors.black12)),
        ),
        child: Text('+'),
      ),
    );
  }

  Widget _countArea() {
    return Container(
      alignment: Alignment.center,
      color: Colors.white,
      child: Text('${item.count}'),
    );
  }
}
