import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../repositories/auth_repository.dart';
import '../providers/states/auth_state.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(this._ref) : super(const AuthState.initial());

  final Ref _ref;

  Future<void> login({required String email, required String password}) async {
    state = const AuthState.loading();
    try {
      final user = await _ref.read(authRepositoryProvider)
          .login(email: email, password: password);
      state = AuthState.success(user);
    } catch (e) {
      state = AuthState.error(e.toString());
    }
  }

  Future<void> register(
      {required String email, required String password}) async {
    state = const AuthState.loading();
    try {
      final user = await _ref.read(authRepositoryProvider)
          .register(email: email, password: password);
      state = AuthState.accountCreated(user);
    } catch (e) {
      state = AuthState.error(e.toString());
    }
  }

  void reset() {
    state = const AuthState.initial();
  }
}

final authNotifierProvider = StateNotifierProvider<AuthNotifier, AuthState>(
    (ref) => AuthNotifier(ref),
);
