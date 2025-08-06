import 'routes/router.dart';
import 'core/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CudddleApp extends ConsumerWidget {
  const CudddleApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(excelRouteProvider);

    return MaterialApp(
      theme: cudddleTheme,
      debugShowCheckedModeBanner: false,
      // localizationsDelegates: AppLocalizations.localizationsDelegates,
      // supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) {
          final media = MediaQuery.of(context);
          Dims.setSize(media);
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaleFactor: 1,
            ),
            child: Router(
              routerDelegate: AutoRouterDelegate(
                router,
                navigatorObservers: () => [CudddleNavigatorObserver()],
              ),
              routeInformationParser: router.defaultRouteParser(),
              routeInformationProvider: router.routeInfoProvider(),
              backButtonDispatcher: RootBackButtonDispatcher(),
            ),
          );
        },
      ),
    );
  }
}
