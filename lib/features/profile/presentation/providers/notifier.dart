import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../routes/router.dart';
import '../../domain/enums.dart';

// ! UnUsed for the mean time
class PageChangeNotifier extends StateNotifier<int> {
  PageChangeNotifier() : super(0);
  int get index => state;
  double get pageProgress => _progress;

  final double _progress = 0.0 + (1 / 7);

  double updateProgress(int currentIndex, int length) {
    double newProgress = index / length;
    return newProgress;
  }

  void fowardNavigate(
    int current,
    int length, {
    required BuildContext context,
  }) {
    // TODO: Chanage at some point to use state
    current < (length - 1)
        ? {state = current, updateProgress(current, length)}
        : _navigatePast(context);
  }

  void _navigatePast(BuildContext context) {
    // CudddleNavigator.of(context).replace(const CuddlePrivacyRoute());
  }

  void navigateBack() => state != 0 ? state-- : state = state;

  void skip({
    required BuildContext context,
  }) =>
      _navigatePast(context);
}

class PreferenceEnumNotifier extends StateNotifier<Preference> {
  PreferenceEnumNotifier() : super(Preference.date);

  void setEnum(Preference newValue) {
    state = newValue;
  }
}

class GenderEnumNotifier extends StateNotifier<Gender> {
  GenderEnumNotifier() : super(Gender.male);

  void setEnum(Gender newValue) {
    state = newValue;
  }
}

class SexEnumNotifier extends StateNotifier<Sex> {
  SexEnumNotifier() : super(Sex.non);

  void setEnum(Sex newValue) {
    state = newValue;
  }
}

class CheckboxListNotifier extends StateNotifier<List<bool>> {
  CheckboxListNotifier(List<bool> initialState) : super(initialState);

  int get count => state.length;

  void toggleCheckbox(int index) {
    state = [
      ...state.sublist(0, index),
      !state[index],
      ...state.sublist(index + 1),
    ];
  }
}
