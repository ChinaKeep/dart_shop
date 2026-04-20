import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../provide/details_info.dart';
import 'package:provider/provider.dart';

class DetailTabbar extends StatelessWidget {
  const DetailTabbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 15.0),
      child: Consumer<DetailsInfoProvide>(
        builder: (context, provide, _) => Row(
          children: [
            _myTabbarLeftAndRight(context, provide, true),
            _myTabbarLeftAndRight(context, provide, false),
          ],
        ),
      ),
    );
  }

  /// 左右两侧 Tab，根据 provide 的 isLeft/isRight 显示选中态，点击时调用同一 Provide 的 changeLeftAndRight
  Widget _myTabbarLeftAndRight(
    BuildContext context,
    DetailsInfoProvide provide,
    bool isLeftTab,
  ) {
    final isSelected = isLeftTab ? provide.isLeft : provide.isRight;
    return InkWell(
      onTap: () {
        if (isLeftTab) {
          provide.changeLeftAndRight('left');
        } else {
          provide.changeLeftAndRight('right');
        }
      },
      child: Container(
        width: ScreenUtil().setWidth(375.0),
        height: ScreenUtil().setHeight(80.0),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(
              width: 1.0,
              color: isSelected ? Colors.pink : Colors.black,
            ),
          ),
        ),
        child: Text(
          isLeftTab ? '详情' : '评价',
          style: TextStyle(
            fontSize: ScreenUtil().setSp(30.0),
            color: isSelected ? Colors.pink : Colors.black,
          ),
        ),
      ),
    );
  }
}
