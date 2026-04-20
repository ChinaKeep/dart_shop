import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_shop/model/category.dart';
import 'package:flutter_shop/model/category_goods.dart';
import 'package:flutter_shop/provide/child_category.dart';
import 'package:flutter_shop/provide/category_goods_list.dart';
import 'package:provider/provider.dart';
import 'package:easy_refresh/easy_refresh.dart';
import '../service/service_method.dart';
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
import 'details_page.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Row(
          children: [
            LeftCategotyNav(),
            Expanded(
              child: Column(
                children: [
                  RightCategoryNav(),
                  Expanded(child: CategoryGoodsList()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 左侧类导航
class LeftCategotyNav extends StatefulWidget {
  const LeftCategotyNav({super.key});

  @override
  State<LeftCategotyNav> createState() => _LeftCategotyNavState();
}

class _LeftCategotyNavState extends State<LeftCategotyNav> {
  List<CategoryBigModel> _list = [];
  int _selectedIndex = 0;
  bool _loadFailed = false;

  @override
  void initState() {
    super.initState();
    _getCategory();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ScreenUtil().setWidth(180),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          right: BorderSide(
            width: ScreenUtil().setWidth(1),
            color: Colors.black12,
          ),
        ),
      ),
      child: _loadFailed
          ? Center(child: Text('加载失败'))
          : _list.isEmpty
          ? Center(child: Text('加载中...'))
          : ListView.builder(
              itemCount: _list.length,
              itemBuilder: (context, index) {
                return _leftInkWell(index);
              },
            ),
    );
  }

  Widget _leftInkWell(int index) {
    final item = _list[index];
    final isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () {
        setState(() => _selectedIndex = index); //去读取分类数据
        context.read<ChildCategory>().getchildCategory(
          item.bxMallSubDto,
          item.mallCategoryId,
        );
      },
      child: Container(
        height: ScreenUtil().setHeight(100),
        width: ScreenUtil().setWidth(180),
        padding: EdgeInsets.only(
          left: ScreenUtil().setWidth(10),
          top: ScreenUtil().setHeight(20),
        ),
        decoration: BoxDecoration(
          color: isSelected ? Color.fromRGBO(244, 245, 245, 1.0) : Colors.white,
          border: Border(
            bottom: BorderSide(
              width: ScreenUtil().setWidth(1),
              color: Colors.black12,
            ),
          ),
        ),
        child: Text(
          item.mallCategoryName,
          style: TextStyle(fontSize: ScreenUtil().setSp(28)),
        ),
      ),
    );
  }

  void _getCategory() async {
    var value = await request('getCategory');
    if (value == null) {
      if (mounted) setState(() => _loadFailed = true);
      return;
    }
    try {
      var data = json.decode(value.toString());
      var rawList = data['data'];
      if (rawList == null || rawList is! List) return;
      var model = CategoryBigListModel.fromJson(rawList);
      setState(() => _list = model.categoryBigList);
      if (_list.isNotEmpty && mounted) {
        context.read<ChildCategory>().getchildCategory(
          _list[0].bxMallSubDto,
          _list[0].mallCategoryId,
        );
      }
    } catch (e) {
      print('分类加载异常：$e');
    }
  }
}

class RightCategoryNav extends StatefulWidget {
  const RightCategoryNav({super.key});

  @override
  State<RightCategoryNav> createState() => _RightCategoryNavState();
}

class _RightCategoryNavState extends State<RightCategoryNav> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ChildCategory>(
      builder: (context, childCategory, _) {
        final list = childCategory.childCategoryList;
        return Container(
          height: ScreenUtil().setHeight(80),
          width: ScreenUtil().setWidth(570),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              bottom: BorderSide(
                width: ScreenUtil().setWidth(1),
                color: Colors.black12,
              ),
            ),
          ),
          child: list.isEmpty
              ? Center(
                  child: Text(
                    '暂无子分类',
                    style: TextStyle(fontSize: ScreenUtil().setSp(24)),
                  ),
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: list.length,
                  itemBuilder: (context, index) =>
                      _rightInkWell(index, list[index]),
                ),
        );
      },
    );
  }

  Widget _rightInkWell(int index, BxMallSubDto item) {
    bool isClicked = context.watch<ChildCategory>().childIndex == index;
    return InkWell(
      onTap: () {
        context.read<ChildCategory>().changeChildIndex(index, item.mallSubId);
        print('点击了右侧导航：${item.mallSubName}');
      },
      child: Container(
        height: ScreenUtil().setHeight(80),
        padding: EdgeInsets.fromLTRB(
          ScreenUtil().setWidth(20),
          ScreenUtil().setHeight(10),
          ScreenUtil().setWidth(20),
          ScreenUtil().setHeight(10),
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            right: BorderSide(
              width: ScreenUtil().setWidth(1),
              color: Colors.black12,
            ),
          ),
        ),
        child: Text(
          item.mallSubName,
          style: TextStyle(
            fontSize: ScreenUtil().setSp(28),
            color: isClicked ? Colors.pink : Colors.black,
          ),
        ),
      ),
    );
  }
}

//商品列表，可以上拉加载
class CategoryGoodsList extends StatefulWidget {
  const CategoryGoodsList({super.key});

  @override
  State<CategoryGoodsList> createState() => _CategoryGoodsListState();
}

class _CategoryGoodsListState extends State<CategoryGoodsList> {
  late EasyRefreshController _refreshController;
  ChildCategory? _childCategory;
  bool _listenerAdded = false;

  void _loadGoods(BuildContext context, {required bool isRefresh}) {
    final childCat = context.read<ChildCategory>();
    final catId = childCat.categoryId;
    final subId = childCat.childIndex == 0
        ? ''
        : childCat.childCategoryList[childCat.childIndex].mallSubId;
    context
        .read<CategoryGoodsListProvide>()
        .loadGoodsList(
          isRefresh: isRefresh,
          categoryId: catId,
          categorySubId: subId,
        )
        .then((result) {
          if (mounted) _refreshController.finishLoad(result);
        });
  }

  void _onChildCategoryChanged() {
    if (!mounted) return;
    _loadGoods(context, isRefresh: true);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_listenerAdded) {
      _listenerAdded = true;
      _childCategory = context.read<ChildCategory>();
      _childCategory!.addListener(_onChildCategoryChanged);
    }
  }

  @override
  void initState() {
    super.initState();
    _refreshController = EasyRefreshController(controlFinishLoad: true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _loadGoods(context, isRefresh: true);
    });
  }

  @override
  void dispose() {
    _childCategory?.removeListener(_onChildCategoryChanged);
    _refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var _scrollController = ScrollController();
    return Consumer<CategoryGoodsListProvide>(
      builder: (context, data, _) {
        // try {
        //   if (context.read<ChildCategory>().page == 1) {
        //     _scrollController.jumpTo(0); //切换分类时，列表位置，放到最上边,说明大类进行切换了

        //     Fluttertoast.showToast(
        //       msg: '暂无数据',
        //       toastLength: Toast.LENGTH_SHORT,
        //       gravity: ToastGravity.CENTER,
        //       backgroundColor: Colors.pink,
        //       textColor: Colors.white,
        //       fontSize: ScreenUtil().setSp(24),
        //     );
        //     //列表位置，放到最上边,说明大类进行切换了
        //     return Center(child: Text('暂无数据'));
        //   }
        // } catch (e) {
        //   return Center(child: Text('加载失败'));
        // }

        final list = data.goodsList;
        return Container(
          width: ScreenUtil().setWidth(570),
          child: EasyRefresh(
            controller: _refreshController,
            footer: ClassicFooter(noMoreText: '没有更多了', failedText: '加载失败'),
            onLoad: () async {
              final cc = context.read<ChildCategory>();
              final catId = cc.categoryId;
              final subId = cc.childIndex == 0
                  ? ''
                  : cc.childCategoryList[cc.childIndex].mallSubId;
              final result = await data.loadGoodsList(
                isRefresh: false,
                categoryId: catId,
                categorySubId: subId,
              );
              if (mounted) _refreshController.finishLoad(result);
            },
            child: ListView.builder(
              controller: _scrollController,
              itemCount: list.length,
              itemBuilder: (context, index) => _listWidget(data, index),
            ),
          ),
        );
      },
    );
  }

  Widget _goodImage(CategoryGoodsListProvide data, int index) {
    return Container(
      width: ScreenUtil().setWidth(200),
      child: Image.network(data.goodsList[index].image),
    );
  }

  Widget _goodName(CategoryGoodsListProvide data, int index) {
    return Container(
      padding: EdgeInsets.all(5.0),
      child: Text(
        data.goodsList[index].goodsName,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: ScreenUtil().setSp(28)),
      ),
    );
  }

  Widget _goodPrice(CategoryGoodsListProvide data, int index) {
    return Container(
      padding: EdgeInsets.only(left: 5.0),
      child: Row(
        children: [
          Text(
            '￥${data.goodsList[index].presentPrice}',
            style: TextStyle(
              color: Colors.pink,
              fontSize: ScreenUtil().setSp(30),
            ),
          ),
          SizedBox(width: ScreenUtil().setWidth(20)),
          Text(
            '￥${data.goodsList[index].oriPrice}',
            style: TextStyle(
              color: Colors.black26,
              decoration: TextDecoration.lineThrough,
              fontSize: ScreenUtil().setSp(24),
            ),
          ),
        ],
      ),
    );
  }

  Widget _listWidget(CategoryGoodsListProvide data, int index) {
    return InkWell(
      onTap: () {
        print('点击了商品：${data.goodsList[index].goodsName}');
        final item = data.goodsList[index];
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsPage(
              goodsId: item.goodsId,
              listItem: item,
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.only(
          top: ScreenUtil().setHeight(5.0),
          bottom: ScreenUtil().setHeight(5.0),
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(
              width: ScreenUtil().setWidth(1),
              color: Colors.black12,
            ),
          ),
        ),
        child: Row(
          children: [
            _goodImage(data, index),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _goodName(data, index),
                SizedBox(height: ScreenUtil().setHeight(30)),
                _goodPrice(data, index),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
