import 'package:flutter/material.dart';
import 'package:flutter_shop/pages/details_page/detail_top_area.dart';
import 'package:flutter_shop/pages/details_page/details_bottom.dart';
import 'package:provider/provider.dart';
import '../provide/details_info.dart';
import '../model/category_goods.dart';
import '../pages/details_page/details_explain.dart';
import '../pages/details_page/details_tabbar.dart';
import '../pages/details_page/details_web.dart';

class DetailsPage extends StatelessWidget {
  final String goodsId;

  /// 来自分类列表的商品项，详情接口异常时用其兜底展示
  final CategoryListData? listItem;

  DetailsPage({super.key, required this.goodsId, this.listItem});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text('商品详情页'),
      ),
      body: FutureBuilder(
        future: _getBackInfo(context),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            var provide = context.watch<DetailsInfoProvide>();
            var info = provide.goodsInfo?.data?.goodInfo;
            // 有商品信息则展示名称和说明，异常时也会显示默认数据（如「暂无详情（数据加载异常）」）
            var displayText = info != null
                ? '${info.goodsName}\n${info.goodsDetail}'
                : provide.detailsInfo;
            return Stack(
              children: [
                Container(
                  child: ListView(
                    children: <Widget>[
                      DetailTopArea(),
                      DetailsExplain(),
                      DetailTabbar(),
                      DetailsWeb(),
                      // 根据 Tab 切换显示「详情」或「评价」内容
                      Consumer<DetailsInfoProvide>(
                        builder: (context, provide, _) {
                          if (provide.isLeft) {
                            return Padding(
                              padding: EdgeInsets.all(12.0),
                              child: Text(
                                info?.goodsDetail ?? '暂无详情描述',
                                style: TextStyle(fontSize: 14),
                              ),
                            );
                          } else {
                            final comments =
                                provide.goodsInfo?.data?.goodComments ?? [];
                            if (comments.isEmpty) {
                              return Padding(
                                padding: EdgeInsets.all(12.0),
                                child: Text(
                                  '暂无评价',
                                  style: TextStyle(color: Colors.grey),
                                ),
                              );
                            }
                            return Padding(
                              padding: EdgeInsets.all(12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: comments
                                    .map(
                                      (c) => Padding(
                                        padding: EdgeInsets.only(bottom: 8.0),
                                        child: Text(
                                          '${c.userName}: ${c.comments}',
                                        ),
                                      ),
                                    )
                                    .toList(),
                              ),
                            );
                          }
                        },
                      ),
                      SizedBox(height: 80), // 底部留白，避免最后内容被底部栏挡住
                    ],
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: DetailsBottom(),
                ),
              ],
            );
          } else {
            return Text('正在加载数据...');
          }
        },
      ),
    );
  }

  Future _getBackInfo(BuildContext context) async {
    await context.read<DetailsInfoProvide>().getGoodsInfo(
      goodsId,
      fallbackItem: listItem,
    );
    return '完成加载';
  }
}
