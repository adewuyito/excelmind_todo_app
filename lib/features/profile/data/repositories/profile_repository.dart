import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:excelmind_todo_app/features/profile/data/data.dart';

final profileRepositoryProvider = Provider<IProfileRepository>((ref) {
  return ProfileRepository(ref);
});

abstract class IProfileRepository {}

class ProfileRepository implements IProfileRepository {
  ProfileRepository(this.ref)
      : profileRemoteSource = ref.watch(profileRemoteSourceProvider),
        profileLocalSource = ref.watch(profileLocalSourceProvider);

  final Ref ref;

  final IProfileRemoteSource profileRemoteSource;
  final IProfileLocalSource profileLocalSource;
}
