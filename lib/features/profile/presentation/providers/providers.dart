import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/enums.dart';
import 'notifier.dart';

final pageIndexProvider = StateNotifierProvider<PageChangeNotifier, int>(
  (_) => PageChangeNotifier(),
);

final sliderProgressProvider = Provider<double>(
  (_) => PageChangeNotifier().pageProgress,
);

final preferenceEnumProvider =
    StateNotifierProvider<PreferenceEnumNotifier, Preference>((ref) {
  return PreferenceEnumNotifier();
});

final genderEnumProvider =
    StateNotifierProvider<GenderEnumNotifier, Gender>((ref) {
  return GenderEnumNotifier();
});

final sexEnumProvider = StateNotifierProvider<SexEnumNotifier, Sex>((ref) {
  return SexEnumNotifier();
});

final interestCheckboxListProvider =
    StateNotifierProvider.family<CheckboxListNotifier, List<bool>, int>(
        (ref, index) {
  return CheckboxListNotifier(List.generate(index, (_) => false));
});
