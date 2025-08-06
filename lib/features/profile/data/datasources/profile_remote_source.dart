import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../core/core.dart';

final profileRemoteSourceProvider = Provider<IProfileRemoteSource>((ref) {
  final httpApi = ref.watch(dioHttpApiProvider);

  return ProfileRemoteSource(httpApi);
});

abstract class IProfileRemoteSource {}

class ProfileRemoteSource implements IProfileRemoteSource {
  ProfileRemoteSource(this.httpApi);

  final IHttpApi httpApi;
}
