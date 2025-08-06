import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../models/user.dart';

final authRemoteSourceProvider = Provider<IAuthRemoteSource>((ref) {
  return AuthRemoteSource(ref);
});

abstract class IAuthRemoteSource {
  Future<User> login({required String email, required String password});
  Future<User> register({required String email, required String password});
}

class AuthRemoteSource implements IAuthRemoteSource {
  AuthRemoteSource(this.ref);

  final Ref ref;

  @override
  Future<User> login({required String email, required String password}) async {
    // TODO: Replace with real API call
    await Future.delayed(Duration(seconds: 1));
    return User(email: email, password: password, role: 'user');
  }

  @override
  Future<User> register(
      {required String email, required String password}) async {
    // TODO: Replace with real API call
    await Future.delayed(Duration(seconds: 1));
    return User(email: email, password: password, role: 'user');
  }
}
