import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provide/cart.dart';
import 'card_page/cart_item.dart';
import 'card_page/cart_bottom.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  void initState() {
    super.initState();
    // 等页面构建完毕后再去读 Provider，避免 context 未挂载的错误
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<CardProvide>().getCordInfo();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Consumer<CardProvide>(
            builder: (context, cardProvide, child) {
              final cardList = cardProvide.cardList;
              return ListView.builder(
                itemCount: cardList.length,
                itemBuilder: (context, index) {
                  return CardItem(item: cardList[index]);
                },
              );
            },
          ),
          const Positioned(bottom: 0, left: 0, child: CartBottom()),
        ],
      ),
    );
  }
}

// class CardPage extends StatefulWidget {
//   const CardPage({super.key});

//   @override
//   State<CardPage> createState() => _CardPageState();
// }

// class _CardPageState extends State<CardPage> {
//   late final Future<void> _initFuture = Future.value();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: FutureBuilder<void>(
//         future: _initFuture,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.done) {
//             return _CartBody();
//           }
//           return const Center(child: CircularProgressIndicator());
//         },
//       ),
//     );
//   }
// }

// class _CartBody extends StatefulWidget {
//   @override
//   State<_CartBody> createState() => _CartBodyState();
// }

// class _CartBodyState extends State<_CartBody> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (mounted) context.read<CardProvide>().getCordInfo();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Consumer<CardProvide>(
//           builder: (context, cardProvide, child) {
//             final cardList = cardProvide.cardList;
//             return ListView.builder(
//               itemCount: cardList.length,
//               itemBuilder: (context, index) {
//                 return CardItem(item: cardList[index]);
//               },
//             );
//           },
//         ),
//         Positioned(bottom: 0, left: 0, child: CartBottom()),
//       ],
//     );
//   }
// }

// class CartPage extends StatefulWidget {
//   const CartPage({super.key});

//   @override
//   State<CartPage> createState() => _CartPageState();
// }

// class _CartPageState extends State<CartPage> {
//   List<String> testList = [];

//   @override
//   void initState() {
//     super.initState();
//     _show();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       child: Column(
//         children: [
//           Container(
//             height: 500.0,
//             child: ListView.builder(
//               itemCount: testList.length,
//               itemBuilder: (context, index) {
//                 return ListTile(title: Text(testList[index]));
//               },
//             ),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               _add();
//             },
//             child: Text('增加'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               _clear();
//             },
//             child: Text('清空'),
//           ),
//         ],
//       ),
//     );
//   }

//   //增加方法：先更新列表并刷新界面，再异步持久化（避免 SharedPreferences 报错时界面也不更新）
//   void _add() async {
//     testList.add('测试数据');
//     if (mounted) setState(() {});
//     print('添加数据后 testList: $testList');
//     try {
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       prefs.setStringList('testList', testList);
//     } catch (e) {
//       print('保存到本地失败: $e');
//     }
//   }

//   //查询（用 getStringList 取列表，key 与 setStringList 一致）
//   void _show() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     final list = prefs.getStringList('testList') ?? [];
//     if (mounted) setState(() => testList = list);
//     print('查询到的 testList: $testList');
//   }

//   void _clear() async {
//     testList.clear();
//     if (mounted) setState(() {});
//     print('清除数据后 testList: $testList');
//     try {
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       prefs.remove('testList');
//     } catch (e) {
//       print('清除本地存储失败: $e');
//     }
//   }
// }
