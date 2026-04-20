import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:flutter_shop/provide/counter.dart';

class MemberPage extends StatelessWidget {
  const MemberPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: <Widget>[
          _topHeader(),
          _orderTitle(),
          _orderType(),
          _actionList(),
        ],
      ),
    );
  }

  Widget _topHeader() {
    return Container(
      width: ScreenUtil().setWidth(750),
      padding: EdgeInsets.all(20),
      color: Colors.pinkAccent,
      child: Column(
        children: <Widget>[
          Container(
            margin: EdgeInsets.only(top: ScreenUtil().setHeight(30)),
            child: ClipOval(
              child: Image.network(
                'http://images.baixingliangfan.cn/compressedPic/20190118101813_9360.jpg',
                width: ScreenUtil().setWidth(150),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: ScreenUtil().setHeight(20)),
            child: Text(
              '东子老师',
              style: TextStyle(
                fontSize: ScreenUtil().setSp(36),
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _orderTitle() {
    return Container(
      margin: EdgeInsets.only(top: ScreenUtil().setHeight(20)),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(width: 1, color: Colors.black12)),
      ),
      child: ListTile(
        leading: Icon(Icons.list),
        title: Text('我的订单'),
        trailing: Icon(Icons.arrow_right),
      ),
    );
  }

  Widget _orderType() {
    return Container(
      margin: EdgeInsets.only(top: ScreenUtil().setHeight(5)),
      padding: EdgeInsets.all(ScreenUtil().setWidth(10)),
      width: ScreenUtil().setWidth(750),
      height: ScreenUtil().setHeight(150),
      color: Colors.white,
      child: Row(
        children: <Widget>[
          _orderTypeItem(Icons.party_mode, '待付款'),
          _orderTypeItem(Icons.query_builder, '待发货'),
          _orderTypeItem(Icons.directions_car, '待收货'),
          _orderTypeItem(Icons.content_paste, '待评价'),
        ],
      ),
    );
  }

  Widget _orderTypeItem(IconData icon, String text) {
    return Container(
      width: ScreenUtil().setWidth(180),
      child: Column(
        children: <Widget>[
          Icon(icon, size: ScreenUtil().setSp(40)),
          Text(text, style: TextStyle(fontSize: ScreenUtil().setSp(28))),
        ],
      ),
    );
  }

  Widget _myListTile(IconData icon, String text) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(width: 1, color: Colors.black12)),
      ),
      child: ListTile(
        leading: Icon(icon),
        title: Text(text),
        trailing: Icon(Icons.arrow_right),
      ),
    );
  }

  Widget _actionList() {
    return Container(
      margin: EdgeInsets.only(top: ScreenUtil().setHeight(5)),
      child: Column(
        children: <Widget>[
          _myListTile(Icons.account_balance_wallet, '我的钱包'),
          _myListTile(Icons.card_giftcard, '抵用券'),
          _myListTile(Icons.collections_bookmark, '我的收藏'),
          _myListTile(Icons.help_outline, '客服'),
          _myListTile(Icons.settings, '设置'),
        ],
      ),
    );
  }
}
