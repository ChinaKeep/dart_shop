import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../model/cardInfo.dart';
import '../../provide/cart.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../card_page/cart_count.dart';

class CardItem extends StatelessWidget {
  CartInfoModel item;
  CardItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    // 使用 minHeight 避免小屏时 150.h 被缩得太小导致 Column 溢出
    final cardHeight = 150.h;
    final minCardHeight = 130.0; // 逻辑像素下限，保证内容区至少约 90
    return Container(
      height: cardHeight > minCardHeight ? cardHeight : minCardHeight,
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          _cartCheckBt(context, item),
          _cartImage(item),
          Expanded(child: _cartGoodsName(item)),
          Expanded(child: _cartPrice(context, item)),
        ],
      ),
    );
  }

  Widget _cartCheckBt(BuildContext context, item) {
    return Container(
      child: Checkbox(
        value: item.isCheck,
        activeColor: Colors.pink,
        onChanged: (value) {
          // Provider.of<CardProvide>(context, listen: false).updateItemCheck(item.goodsId, value!);
          context.read<CardProvide>().updateItemCheck(item.goodsId, value!);
          context.read<CardProvide>().isAllCheck = context
              .read<CardProvide>()
              .cardList
              .every((element) => element.isCheck);
        },
      ),
    );
  }

  Widget _cartImage(item) {
    return Container(
      width: ScreenUtil().setWidth(100.0),
      height: ScreenUtil().setHeight(100.0),
      padding: EdgeInsets.all(3.0),
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: Colors.black12),
      ),
      child: Image.network(item.images),
    );
  }

  Widget _cartGoodsName(item) {
    return Container(
      padding: EdgeInsets.all(10.0),
      alignment: Alignment.centerLeft,
      child: Column(
        mainAxisSize: MainAxisSize.min, //不额外扩展，只显示实际大小
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(item.goodsName, maxLines: 2, overflow: TextOverflow.ellipsis),
          CartCount(item: item),
        ],
      ),
    );
  }

  //商品价格
  Widget _cartPrice(context, item) {
    return Container(
      padding: EdgeInsets.all(10.0),
      alignment: Alignment.centerRight,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('价格：￥${item.price}', overflow: TextOverflow.ellipsis),
          SizedBox(height: 4.0),
          InkWell(
            onTap: () {
              print('删除按钮点击了');
              Provider.of<CardProvide>(
                context,
                listen: false,
              ).deleteOneGoods(item.goodsId);
            },
            child: Icon(
              Icons.delete_forever,
              color: Colors.black26,
              size: 30.0,
            ),
          ),
        ],
      ),
    );
  }
}
