import 'package:flutter/material.dart';
import 'package:flutter_shop/provide/details_info.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailTopArea extends StatelessWidget {
  const DetailTopArea({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child:
          context.read<DetailsInfoProvide>().goodsInfo?.data?.goodInfo != null
          ? Column(
              children: [
                _goodsImage(
                  context
                      .read<DetailsInfoProvide>()
                      .goodsInfo!
                      .data!
                      .goodInfo!
                      .image1,
                ),
                _goodsName(
                  context
                      .read<DetailsInfoProvide>()
                      .goodsInfo!
                      .data!
                      .goodInfo!
                      .goodsName,
                ),
                _goodsNum(
                  context
                      .read<DetailsInfoProvide>()
                      .goodsInfo!
                      .data!
                      .goodInfo!
                      .amount,
                ),
              ],
            )
          : Text('正在加载数据...'),
    );
  }

  Widget _goodsImage(url) {
    return Image.network(
      url,
      // fit: BoxFit.cover,
      width: ScreenUtil().setWidth(740.0),
      // height: ScreenUtil().setHeight(400).h,
    );
  }

  Widget _goodsName(name) {
    return Container(
      width: ScreenUtil().setWidth(740.0),
      padding: EdgeInsets.only(left: 10.0),
      child: Text(name, style: TextStyle(fontSize: ScreenUtil().setSp(30).sp)),
    );
  }

  Widget _goodsNum(num) {
    return Container(
      width: ScreenUtil().setWidth(730.0),
      padding: EdgeInsets.only(left: 15.0),
      margin: EdgeInsets.only(top: 8.0),
      child: Text(
        '编号:$num',
        style: TextStyle(
          fontSize: ScreenUtil().setSp(18).sp,
          color: Colors.black12,
        ),
      ),
    );
  }
}
