import 'package:flutter/material.dart';

import '../../../../gen/fonts.gen.dart';
import '../../domain/enums.dart' show Preference;
import '../../../../core/core.dart' show appColors, padding;

class PreferenceRadioWidget extends StatelessWidget {
  const PreferenceRadioWidget({
    super.key,
    required Preference? prefence,
    required this.value,
    this.onChangedValue,
  }) : _prefence = prefence;

  final Preference? _prefence;
  final Preference value;
  final void Function(Preference?)? onChangedValue;

  final TextStyle listTitleTileStyle = const TextStyle(
    fontFamily: FontFamily.athletics,
    fontSize: 14,
    fontWeight: FontWeight.w700,
  );

  final TextStyle listSubTitleTileStyle = const TextStyle(
    fontFamily: FontFamily.athletics,
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: padding),
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: appColors.greyF6F6F6,
        borderRadius: BorderRadius.circular(16),
      ),
      child: RadioListTile<Preference>(
        fillColor: WidgetStatePropertyAll<Color>(
          appColors.grey767676.withAlpha(150),
        ),
        title: Text(value.title, style: listTitleTileStyle),
        subtitle: Text(
          value.subtitle,
          style: listSubTitleTileStyle,
        ),
        secondary: Text(
          value.leading,
          style: const TextStyle(fontSize: 32),
        ),
        value: value,
        groupValue: _prefence,
        onChanged: onChangedValue,
        controlAffinity: ListTileControlAffinity.trailing,
      ),
    );
  }
}
