import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/core.dart';
@RoutePage()
class DashboardView extends ConsumerWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AutoTabsRouter.tabBar(
      physics: const NeverScrollableScrollPhysics(),
      homeIndex: 0,
      routes: const [
       
      ],
      builder: (context, child, tabController) {
        final tabsRouter = AutoTabsRouter.of(context);
        return Scaffold(
          body: child,
          bottomNavigationBar: CuddleNavigationBar(tabsRouter: tabsRouter),
        );
      },
    );
  }
}

class CuddleNavigationBar extends StatelessWidget {
  const CuddleNavigationBar({
    super.key,
    required this.tabsRouter,
  });

  final TabsRouter tabsRouter;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Divider(
          thickness: 0.33,
          height: 0,
          color: appColors.appbarUnderline,
        ),
        NavigationBar(
          selectedIndex: tabsRouter.activeIndex,
          onDestinationSelected: tabsRouter.setActiveIndex,
          backgroundColor: appColors.white,
          indicatorColor: appColors.transparent,
          overlayColor: WidgetStateColor.transparent,
          destinations: [],
        ),
      ],
    );
  }
}
