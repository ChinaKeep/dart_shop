import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import './cart_page.dart';
import './category_page.dart';
import './home_page.dart';
import './member_page.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../provide/currentIndex.dart';

class IndexPage extends StatelessWidget {
  final List<Widget> tabBodies = [
    const HomePage(),
    const CategoryPage(),
    const CartPage(),
    const MemberPage(),
  ];

  final List<BottomNavigationBarItem> bottomTabs = [
    const BottomNavigationBarItem(icon: Icon(CupertinoIcons.home), label: '首页'),
    const BottomNavigationBarItem(
      icon: Icon(CupertinoIcons.search),
      label: '分类',
    ),
    const BottomNavigationBarItem(
      icon: Icon(CupertinoIcons.shopping_cart),
      label: '购物车',
    ),
    const BottomNavigationBarItem(
      icon: Icon(CupertinoIcons.profile_circled),
      label: '我的',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<CurrentIndexProvide>(
      builder: (context, currentIndexProvide, child) {
        return Scaffold(
          backgroundColor: const Color.fromRGBO(244, 245, 245, 1.0),
          appBar: AppBar(
            title: Text(
              ['百姓生活+', '商品分类', '购物车', '我的'][currentIndexProvide.currentIndex],
            ),
            elevation: 0.0,
          ),
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: currentIndexProvide.currentIndex,
            items: bottomTabs,
            onTap: (index) {
              currentIndexProvide.currentIndex = index;
              currentIndexProvide.changeIndex(index);
            },
          ),
          body: IndexedStack(
            index: currentIndexProvide.currentIndex,
            children: tabBodies,
          ),
        );
      },
    );
  }
}

// class IndexPage extends StatefulWidget {
//   const IndexPage({super.key});

//   @override
//   State<IndexPage> createState() => _IndexPageState();
// }

// class _IndexPageState extends State<IndexPage> {
//   final List<BottomNavigationBarItem> _bottomTabs = [
//     BottomNavigationBarItem(icon: Icon(CupertinoIcons.home), label: '首页'),
//     BottomNavigationBarItem(icon: Icon(CupertinoIcons.search), label: '分类'),
//     BottomNavigationBarItem(
//       icon: Icon(CupertinoIcons.shopping_cart),
//       label: '购物车',
//     ),
//     BottomNavigationBarItem(
//       icon: Icon(CupertinoIcons.profile_circled),
//       label: '我的',
//     ),
//   ];

//   final List<Widget> _tabBodies = [
//     HomePage(),
//     CategoryPage(),
//     CartPage(),
//     MemberPage(),
//   ];
//   int _currentIndex = 0;
//   var _currentPage;

//   @override
//   void initState() {
//     _currentPage = _tabBodies[_currentIndex];
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     ScreenUtil.init(
//       context,
//       designSize: Size(750, 1334),
//       minTextAdapt: true,
//     ); //相当于全局初始化

//     final _titles = ['百姓生活+', '商品分类', '购物车', '我的'];
//     return Scaffold(
//       backgroundColor: Color.fromRGBO(244, 245, 245, 1.0),
//       appBar: AppBar(title: Text(_titles[_currentIndex]), elevation: 0.0),
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed,
//         currentIndex: _currentIndex,
//         items: _bottomTabs,
//         onTap: (index) {
//           setState(() {
//             _currentIndex = index;
//             _currentPage = _tabBodies[index];
//           });
//         },
//       ),
//       body: IndexedStack(index: _currentIndex, children: _tabBodies),
//     );
//   }
// }
