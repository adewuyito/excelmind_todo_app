import 'package:auto_route/auto_route.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final authGuardProvider = Provider<AuthGuard>((ref) {
  // final authState = ref.watch(authStateProvider);

  return AuthGuard();
});

class AuthGuard extends AutoRouteGuard {
  // AuthGuard(this.authState);

  // final AuthStateProvider authState;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    resolver.next();
  }
}
