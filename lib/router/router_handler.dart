import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../pages/index_page.dart';
import '../pages/details_page.dart';

/// 详情页路由的 builder（对应老版本 fluro 的 detailsHandler）
/// fluro: params['id'].first → go_router: state.pathParameters['id']
Widget detailsRouteBuilder(BuildContext context, GoRouterState state) {
  final goodsId = state.pathParameters['id'] ?? '';
  debugPrint('index>details goodsId is $goodsId');
  return DetailsPage(goodsId: goodsId);
}

/// 统一的路由配置，供 main.dart 使用
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    // GoRoute(path: '/', builder: (context, state) => const IndexPage()),
    GoRoute(path: '/', builder: (context, state) => IndexPage()),
    GoRoute(path: '/details/:id', builder: detailsRouteBuilder),
  ],
);
