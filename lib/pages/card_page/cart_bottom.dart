import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_shop/provide/cart.dart';
import 'package:provider/provider.dart';

class CartBottom extends StatelessWidget {
  const CartBottom({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5.0),
      color: Colors.white,
      child: Consumer(
        builder: (context, CardProvide cardProvide, child) {
          return Row(
            children: [
              _selectAllBtn(context),
              _allPrice(context),
              _goButton(context),
            ],
          );
        },
      ),
    );
  }

  Widget _selectAllBtn(BuildContext context) {
    bool isAllCheck = Provider.of<CardProvide>(context).isAllCheck;
    bool allCheck = context.read<CardProvide>().isAllCheck;
    return Container(
      child: Row(
        children: [
          Checkbox(
            value: allCheck,
            activeColor: Colors.pink,
            onChanged: (value) {
              context.read<CardProvide>().isAllCheck = value!;
              context.read<CardProvide>().changeAllCheckBtnState(value!);
            },
          ),
          Text('全选'),
        ],
      ),
    );
  }

  Widget _allPrice(context) {
    double allPrice = Provider.of<CardProvide>(context).allPrice;
    int allGoodsCount = Provider.of<CardProvide>(context).allGoodsCount;

    return Container(
      width: ScreenUtil().setWidth(430.0),
      child: Column(
        children: [
          Container(
            alignment: Alignment.centerRight,
            width: ScreenUtil().setWidth(280),
            child: Row(
              children: [
                Text('合计:', style: TextStyle(fontSize: ScreenUtil().setSp(36))),
                Text(
                  '￥${allPrice.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: ScreenUtil().setSp(36),
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),
          Container(
            alignment: Alignment.centerRight,
            width: ScreenUtil().setWidth(280),
            child: Text(
              '满10元免配送费，预购免配送费',
              style: TextStyle(
                fontSize: ScreenUtil().setSp(22),
                color: Colors.black38,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _goButton(BuildContext context) {
    final allGoodsCount = Provider.of<CardProvide>(context).allGoodsCount;
    return Container(
      margin: EdgeInsets.only(left: 10.0),
      width: ScreenUtil().setWidth(140.0),
      height: ScreenUtil().setHeight(80.0),
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(10.0),
      ),
      alignment: Alignment.center,
      child: InkWell(
        onTap: () => print('结算'),
        borderRadius: BorderRadius.circular(10.0),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          alignment: Alignment.center,
          child: Text(
            '结算($allGoodsCount)',
            style: TextStyle(
              color: Colors.white,
              fontSize: ScreenUtil().setSp(28),
            ),
          ),
        ),
      ),
    );
  }
}
