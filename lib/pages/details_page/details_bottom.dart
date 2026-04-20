import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_shop/provide/currentIndex.dart';
import '../../provide/details_info.dart';
import '../../provide/cart.dart';
import 'package:provider/provider.dart';

class DetailsBottom extends StatelessWidget {
  const DetailsBottom({super.key});

  @override
  Widget build(BuildContext context) {
    var goodsInfo = context.read<DetailsInfoProvide>().goodsInfo;
    var goodInfo = goodsInfo?.data?.goodInfo;
    var cartProvide = context.read<CardProvide>();
    var goodsId = goodInfo?.goodsId;
    var goodsName = goodInfo?.goodsName;
    var count = 1;
    var price = goodInfo?.presentPrice;
    var images = goodInfo?.image1;

    return Container(
      width: ScreenUtil().setWidth(750),
      color: Colors.white,
      height: ScreenUtil().setHeight(80),
      child: Row(
        children: [
          Stack(
            //多个叠加到一块，用层叠stack显示
            children: [
              InkWell(
                onTap: () {
                  print('进入购物车');
                  // context.read<CurrentIndexProvide>().currentIndex = 2;
                  context.read<CurrentIndexProvide>().changeIndex(2);
                  Navigator.pop(context);
                },
                child: Container(
                  width: ScreenUtil().setWidth(110),
                  alignment: Alignment.center,
                  child: Icon(Icons.shopping_cart, color: Colors.pink),
                ),
              ),
              //增加气泡
              Consumer(
                builder: (context, value, child) {
                  int goodsCount = context.watch<CardProvide>().allGoodsCount;
                  return Positioned(
                    //需要定位的，所以用positioned包裹
                    top: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.fromLTRB(6, 2, 6, 2),
                      decoration: BoxDecoration(
                        color: Colors.pink,
                        border: Border.all(width: 2, color: Colors.white),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '$goodsCount',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          InkWell(
            onTap: () async {
              print('加入购物车');
              await cartProvide.save(goodsId, goodsName, count, price, images);
            },
            child: Container(
              color: Colors.green,
              width: ScreenUtil().setWidth(320),
              height: ScreenUtil().setHeight(80),
              alignment: Alignment.center,
              child: Text(
                '加入购物车',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: ScreenUtil().setSp(30),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () async {
              print('立即购买');
              //立即购买的时候，清空购物车数据，模拟直接购买当前商品的效果
              await cartProvide.remove();
            },
            child: Container(
              color: Colors.orange,
              width: ScreenUtil().setWidth(320),
              height: ScreenUtil().setHeight(80),
              alignment: Alignment.center,
              child: Text(
                '立即购买',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: ScreenUtil().setSp(30),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
