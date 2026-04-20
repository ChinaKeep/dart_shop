import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';
import '../../provide/details_info.dart';

class DetailsWeb extends StatelessWidget {
  const DetailsWeb({super.key});

  @override
  Widget build(BuildContext context) {
    var goodsDetails = context
        .read<DetailsInfoProvide>()
        .goodsInfo
        ?.data
        ?.goodInfo
        ?.goodsDetail;
    print('goodsDetails: $goodsDetails');
    return Consumer(
      builder: (context, DetailsInfoProvide provide, _) {
        var isLeft = provide.isLeft;
        if (isLeft) {
          return Container(
            width: ScreenUtil().setWidth(750.0),
            padding: EdgeInsets.all(10.0),
            child: Html(data: goodsDetails ?? '暂无数据'),
          );
        } else {
          return Text('暂无评价');
        }
      },
    );
  }
}
