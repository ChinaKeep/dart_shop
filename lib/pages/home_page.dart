import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_shop/config/service_url.dart';
import 'package:flutter_shop/service/service_method.dart';
import '../config/httpHeaders.dart';
import 'package:flutter_swiper_null_safety_flutter3/flutter_swiper_null_safety_flutter3.dart';
import 'dart:convert';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:easy_refresh/easy_refresh.dart';
import '../pages/details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true; //保持页面状态
  int page = 1;
  List<Map> hotGoodsList = [];

  TextEditingController typeController = TextEditingController();
  String showText = '还没有请求数据';
  String homePageContent = '正在获取数据';
  @override
  void initState() {
    request(
      'homePageContent',
      defaultFormData: {'lon': '115.02932', 'lat': '35.76189'},
    ).then((value) {
      setState(() {
        homePageContent = value.toString();
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Scaffold(
        body:
            // SingleChildScrollView(
            //   child: Column(
            //     children: <Widget>[
            //       ElevatedButton(onPressed: () {}, child: Text('请求数据')),
            //       Text(homePageContent),
            //     ],
            //   ),
            // ),
            FutureBuilder(
              future: request(
                'homePageContent',
                defaultFormData: {'lon': '115.02932', 'lat': '35.76189'},
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Text(
                    '正在获取数据。。。。。。',
                    style: TextStyle(fontSize: ScreenUtil().setSp(28)),
                  );
                }
                if (snapshot.hasData && snapshot.data != null) {
                  try {
                    var data = json.decode(snapshot.data.toString());
                    List<Map> swiper = (data['data']['slides'] as List).cast();
                    List<Map> navigatorList = (data['data']['category'] as List)
                        .cast();
                    String adPicture =
                        data['data']['advertesPicture']['PICTURE_ADDRESS'];
                    String leaderImage =
                        data['data']['shopInfo']['leaderImage'];
                    String leaderPhone =
                        data['data']['shopInfo']['leaderPhone'];
                    List<Map> recommendList =
                        (data['data']['recommend'] as List).cast();
                    String floor1Title =
                        data['data']['floor1Pic']['PICTURE_ADDRESS'];
                    List<Map> floor1 = (data['data']['floor1'] as List).cast();
                    String floor2Title =
                        data['data']['floor2Pic']['PICTURE_ADDRESS'];
                    List<Map> floor2 = (data['data']['floor2'] as List).cast();
                    String floor3Title =
                        data['data']['floor3Pic']['PICTURE_ADDRESS'];
                    List<Map> floor3 = (data['data']['floor3'] as List).cast();
                    // return SingleChildScrollView(
                    return EasyRefresh(
                      footer: ClassicFooter(
                        triggerOffset: 100.0,
                        clamping: true,
                        noMoreText: '没有更多了',
                        failedText: '加载失败',
                      ),
                      child: ListView(
                        children: <Widget>[
                          SwiperDiy(swiperDataList: swiper),
                          TopNavigator(navigatorList: navigatorList),
                          AdBanner(adPicture: adPicture),
                          LeaderPhone(
                            leaderImage: leaderImage,
                            leaderPhone: leaderPhone,
                          ),
                          Recommend(recommendList: recommendList),
                          FloorTitle(pictureAddress: floor1Title),
                          FloorContent(floorGoodsList: floor1),
                          FloorTitle(pictureAddress: floor2Title),
                          FloorContent(floorGoodsList: floor2),
                          FloorTitle(pictureAddress: floor3Title),
                          FloorContent(floorGoodsList: floor3),
                          _hotGoods(),
                        ],
                      ),
                      onLoad: () async {
                        var value = await request(
                          servicePath['homePageBelowContent']!,
                          defaultFormData: {'page': page},
                        );
                        if (value == null) return;
                        try {
                          var data = json.decode(value.toString());
                          List<Map> newGoodsList =
                              (data['data']['list'] as List).cast();
                          setState(() {
                            hotGoodsList.addAll(newGoodsList);
                            page++;
                          });
                        } catch (_) {}
                      },
                    );
                  } catch (e) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 48,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 8),
                          Text(
                            '数据加载异常',
                            style: TextStyle(fontSize: ScreenUtil().setSp(28)),
                          ),
                        ],
                      ),
                    );
                  }
                }
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.cloud_off, size: 48, color: Colors.grey),
                      SizedBox(height: 8),
                      Text(
                        '加载失败，请检查网络或稍后重试',
                        style: TextStyle(fontSize: ScreenUtil().setSp(28)),
                      ),
                    ],
                  ),
                );
              },
            ),
      ),
    );
  }

  void _getHotGoods() async {
    var value = await request(
      servicePath['homePageBelowContent']!,
      defaultFormData: {'page': page},
    );
    if (value == null) return;
    try {
      var data = json.decode(value.toString());
      List<Map> newGoodsList = (data['data']['list'] as List).cast();
      setState(() {
        hotGoodsList.addAll(newGoodsList);
        page++;
      });
    } catch (_) {}
  }

  Widget hotTile = Container(
    margin: EdgeInsets.only(top: 10.0),
    alignment: Alignment.center,
    child: Text('火爆专区'),
  );

  Widget _wrapList() {
    if (hotGoodsList.length != 0) {
      List<Widget> listWidget = hotGoodsList.map((item) {
        return InkWell(
          onTap: () {
            print('点击了火爆专区');
            //跳转到详情页
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailsPage(goodsId: item['goodsId']),
              ),
            );
          },
          child: Container(
            width: ScreenUtil().setWidth(372),
            color: Colors.white,
            padding: EdgeInsets.all(5.0),
            margin: EdgeInsets.only(bottom: 10.0),
            child: Column(
              children: <Widget>[
                Image.network(item['image']),
                Text(
                  item['name'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.pink,
                    fontSize: ScreenUtil().setSp(28),
                  ),
                ),
                Row(
                  children: <Widget>[
                    Text('￥${item['mallPrice']}'),
                    Text(
                      '￥${item['price']}',
                      style: TextStyle(
                        color: Colors.black26,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }).toList();
      //流式布局
      return Wrap(spacing: 2, runSpacing: 2, children: listWidget);
    } else {
      return Text('');
    }
  }

  Widget _hotGoods() {
    return Container(child: Column(children: <Widget>[hotTile, _wrapList()]));
  }

  void _jike() {
    print('开始请求数据。。。。。。。。。。。。');
    getHttp().then((val) {
      print('请求结果：$val');
      setState(() {
        showText = val.toString();
      });
    });
  }

  Future getHttp() async {
    try {
      Response response;
      Dio dio = Dio();
      dio.options.headers = HttpHeaders;
      response = await dio.get('https://time.geekbang.org/serv/v2/explore/all');
      print(response);
    } catch (e) {
      print('error:$e');
    }
  }
}

// 首页轮播组
//
// 件
class SwiperDiy extends StatelessWidget {
  List swiperDataList = [];
  SwiperDiy({super.key, required this.swiperDataList});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: ScreenUtil().setHeight(333),
      width: ScreenUtil().setWidth(750),
      child: Swiper(
        itemBuilder: (BuildContext context, int index) {
          return Image.network(swiperDataList[index]['image']);
        },
        itemCount: swiperDataList.length,
        pagination: SwiperPagination(),
        autoplay: true,
      ),
    );
  }
}

class TopNavigator extends StatelessWidget {
  List navigatorList;
  TopNavigator({super.key, required this.navigatorList});

  Widget _gridViewItemUI(BuildContext context, item) {
    return InkWell(
      onTap: () {
        print('点击了导航');
      },
      child: Column(
        children: <Widget>[
          Image.network(item['image'], width: ScreenUtil().setWidth(95)),
          Text(item['mallCategoryName']),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: ScreenUtil().setHeight(320),
      padding: EdgeInsets.all(3.0),
      child: GridView.count(
        physics: NeverScrollableScrollPhysics(), //禁止回弹
        crossAxisCount: 5,
        padding: EdgeInsets.all(5.0),
        children: navigatorList.map((item) {
          return _gridViewItemUI(context, item);
        }).toList(),
      ),
    );
  }
}

// 首页广告
class AdBanner extends StatelessWidget {
  String adPicture;
  AdBanner({super.key, required this.adPicture});
  @override
  Widget build(BuildContext context) {
    return Container(child: Image.network(adPicture));
  }
}

//电话模块

class LeaderPhone extends StatelessWidget {
  String leaderImage;
  String leaderPhone;
  LeaderPhone({
    super.key,
    required this.leaderImage,
    required this.leaderPhone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: InkWell(
        onTap: () {
          _launchURL();
        },
        child: Image.network(leaderImage),
      ),
    );
  }

  void _launchURL() async {
    final Uri url = Uri(scheme: 'tel', path: leaderPhone);
    if (!await launchUrl(url)) {
      throw 'Could not launch $url';
    }
  }
}

//商品推荐类
class Recommend extends StatelessWidget {
  List recommendList;
  Recommend({super.key, required this.recommendList});
  //标题组件
  Widget _titleWidget() {
    return Container(
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.fromLTRB(10.0, 2.0, 0, 5.0),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(width: 0.5, color: Colors.black12)),
      ),
      child: Text('商品推荐', style: TextStyle(color: Colors.pink)),
    );
  }

  //商品单独项
  Widget _item(index) {
    return InkWell(
      onTap: () {
        print('点击了推荐商品');
      },
      child: Container(
        height: ScreenUtil().setHeight(330),
        width: ScreenUtil().setWidth(250),
        padding: EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(left: BorderSide(width: 0.5, color: Colors.black12)),
        ),
        child: Column(
          children: <Widget>[
            Image.network(recommendList[index]['image']),
            Text('￥${recommendList[index]['mallPrice']}'),
            Text(
              '￥${recommendList[index]['price']}',
              style: TextStyle(
                color: Colors.black26,
                decoration: TextDecoration.lineThrough,
              ),
            ),
          ],
        ),
      ),
    );
  }

  //横向列表
  Widget _recommendList() {
    return Container(
      height: ScreenUtil().setHeight(330),
      margin: EdgeInsets.only(top: 10.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: recommendList.length,
        itemBuilder: (context, index) {
          return _item(index);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: ScreenUtil().setHeight(380),
      margin: EdgeInsets.only(top: 10.0),
      child: Column(children: <Widget>[_titleWidget(), _recommendList()]),
    );
  }
}

//楼层标题
class FloorTitle extends StatelessWidget {
  String pictureAddress;
  FloorTitle({super.key, required this.pictureAddress});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.0),
      height: ScreenUtil().setHeight(100),
      child: Image.network(pictureAddress),
    );
  }
}

//楼层商品列表
class FloorContent extends StatelessWidget {
  List floorGoodsList;
  FloorContent({super.key, required this.floorGoodsList});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: ScreenUtil().setHeight(400),
      child: Column(children: <Widget>[_firstRow(), _otherGoods()]),
    );
  }

  Widget _firstRow() {
    return Row(
      children: <Widget>[
        _goodsItem(floorGoodsList[0]),
        Column(
          children: <Widget>[
            _goodsItem(floorGoodsList[1]),
            _goodsItem(floorGoodsList[2]),
          ],
        ),
      ],
    );
  }

  Widget _goodsItem(Map goods) {
    return Container(
      padding: EdgeInsets.all(8.0),
      width: ScreenUtil().setWidth(375),
      child: InkWell(
        onTap: () {
          print('点击了楼层商品');
        },
        child: Image.network(goods['image']),
      ),
    );
  }

  Widget _otherGoods() {
    return Row(
      children: <Widget>[
        _goodsItem(floorGoodsList[3]),
        _goodsItem(floorGoodsList[4]),
      ],
    );
  }
}

// class HotGoods extends StatefulWidget {
//   const HotGoods({super.key});

//   @override
//   State<HotGoods> createState() => _HotGoodsState();
// }

// class _HotGoodsState extends State<HotGoods> {
//   @override
//   void initState() {
//     super.initState();
//     request('homePageBelowContent', defaultFormData: {'page': 1}).then((value) {
//       print('火爆专区数据：$value');
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(child: Text('火爆专区'));
//   }
// }

/*
 Scaffold(
      appBar: AppBar(title: Text('美好人间')),
      // body: Center(child: Text('商城首页')));
      body: Column(
        children: <Widget>[
          TextField(
            controller: typeController,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.all(10.0),
              hintText: '请输入内容',
              border: OutlineInputBorder(),
            ),
            autofocus: false, //自动对焦关闭，防止键盘弹出
          ),
          ElevatedButton(
            onPressed: () {
              _choiceAction();
            },
            child: Text('选择完毕'),
          ),
          Text(showText, overflow: TextOverflow.ellipsis, maxLines: 1),
        ],
      ),
    );
void _choiceAction() {
  print('开始选择你喜欢的类型。。。。。。。。。。。。');
  if (typeController.text.toString() == '') {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(title: Text('请输入内容,内容不能为空')),
    );
  } else {
    showText = '你选择的类型是：${typeController.text}';
    // getHttp(showText.toString()).then((val) {
    //   print('请求结果：$val');
    //   setState(() {
    //     showText = val.toString();
    //   });
    // });
    postHttp(showText.toString()).then((val) {
      print('请求结果：$val');
      setState(() {
        showText = val.toString();
      });
    });
  }
}

Future getHttp(String typeText) async {
  try {
    Response response;
    response = await Dio().get(
      'https://raw.githubusercontent.com/ChinaKeep/flutter_shop_api/main/productlist.json',
      queryParameters: {'name': typeText},
    );
    print(response);
    return response.data;
  } catch (e) {
    print('error:$e');
    return '请求失败';
  }
}

Future postHttp(String typeText) async {
  try {
    Response response;
    response = await Dio().post(
      'https://raw.githubusercontent.com/ChinaKeep/flutter_shop_api/main/post_dabaojian.json',
      // data: {'name': typeText},
    );
    print('post: $response');
    return response.data;
  } catch (e) {
    print('error:$e');
    return '请求失败';
  }
}

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     getHttp();
//     return Scaffold(
//       appBar: AppBar(title: Text('美好人间')),
//       // body: Center(child: Text('商城首页')));
//       body: Column(
//         children: <Widget>[
//           TextField(
//             controller: typeController,
//           )
//         ],
//       ),
//     );
//   }

void getHttp() async {
  try {
    var response = await Dio().get(
      'https://raw.githubusercontent.com/ChinaKeep/flutter_shop_api/main/productlist.json',
    );
    print(response);
  } catch (e) {
    print('error:$e');
  }
}
*/
