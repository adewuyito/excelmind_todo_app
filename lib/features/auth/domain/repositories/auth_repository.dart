import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../data/datasources/auth_remote_source.dart';
import '../../data/datasources/auth_local_source.dart';
import '../../data/models/user.dart';

final authRepositoryProvider = Provider<IAuthRepository>((ref) {
  return AuthRepository(ref);
});

abstract class IAuthRepository {
  /// gets the cached id token of the current firebase user
  String? getIdToken();

  /// store a id token of the current firebase user
  Future<void> cacheIdToken(String idToken);

  /// removes a stored id token
  Future<void> removeIdToken();

  /// login with email and password
  Future<User> login({required String email, required String password});

  /// register with email and password
  Future<User> register({required String email, required String password});
}

class AuthRepository implements IAuthRepository {
  AuthRepository(this.ref)
      : authRemoteSource = ref.watch(authRemoteSourceProvider),
        authLocalSource = ref.watch(authLocalSourceProvider);

  final Ref ref;

  final IAuthRemoteSource authRemoteSource;
  final IAuthLocalSource authLocalSource;

  @override
  String? getIdToken() => authLocalSource.getIdToken();

  @override
  Future<void> cacheIdToken(String idToken) =>
      authLocalSource.cacheIdToken(idToken);

  @override
  Future<void> removeIdToken() => authLocalSource.removeIdToken();

  @override
  Future<User> login({required String email, required String password}) {
    return authRemoteSource.login(email: email, password: password);
  }

  @override
  Future<User> register({required String email, required String password}) {
    return authRemoteSource.register(email: email, password: password);
  }
}
