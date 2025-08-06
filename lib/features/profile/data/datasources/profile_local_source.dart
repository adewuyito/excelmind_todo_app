import 'package:excelmind_todo_app/core/services/storage/shared_pref_storage_service.dart';
import 'package:excelmind_todo_app/core/services/storage/storage_service.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';


final profileLocalSourceProvider = Provider<IProfileLocalSource>((ref) {
  final sharedPrefStorageService = ref.watch(sharedPrefStorageProvider);

  return ProfileLocalSource(sharedPrefStorageService);
});

abstract class IProfileLocalSource {}

class ProfileLocalSource implements IProfileLocalSource {
  ProfileLocalSource(this.storageService);

  final StorageService storageService;

  final userStorageKey = 'userStorageKey';
}
