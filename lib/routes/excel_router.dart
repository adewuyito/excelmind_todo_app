import 'route_guard.dart';
import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'excel_router.gr.dart';

final excelRouteProvider = Provider<ExcelRouter>((ref) {
  return ExcelRouter(authGuard: ref.watch(authGuardProvider));
});

class TransitionsBuilder {
  static Widget fadeTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    /// you get an animation object and a widget
    /// make your own transition
    return FadeTransition(opacity: animation, child: child);
  }
}

@AutoRouterConfig(replaceInRouteName: 'Page|View|Screen,Route')
class ExcelRouter extends RootStackRouter {
  ExcelRouter({required this.authGuard});
  AuthGuard authGuard;

  @override
  List<AutoRoute> get routes => [
 ];

  CustomRoute routeWithFadeTransition({
    required PageInfo page,
    bool initial = false,
    String? path,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transitionsBuilder = TransitionsBuilders.fadeIn,
    List<AutoRoute>? children,
  }) {
    return CustomRoute(
      path: path,
      page: page,
      initial: initial,
      transitionsBuilder: transitionsBuilder,
      duration: const Duration(milliseconds: 400),
      guards: [authGuard],
      children: children,
    );
  }
}
