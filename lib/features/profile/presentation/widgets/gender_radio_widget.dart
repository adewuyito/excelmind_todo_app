import 'package:flutter/material.dart';

import '../../../../gen/fonts.gen.dart';
import '../../domain/enums.dart' show Gender;
import '../../../../core/core.dart' show appColors, padding, DimsExtension;

class GenderRadioWidget extends StatelessWidget {
  const GenderRadioWidget({
    super.key,
    required Gender? genders,
    required this.value,
    this.onChangedValue,
  }) : _prefence = genders;

  final Gender? _prefence;
  final Gender value;
  final void Function(Gender?)? onChangedValue;

  final TextStyle listTitleTileStyle = const TextStyle(
    fontFamily: FontFamily.athletics,
    fontSize: 16,
    fontWeight: FontWeight.w700,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: padding),
      height: 60.dx,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: appColors.greyF6F6F6,
        borderRadius: BorderRadius.circular(16),
      ),
      child: RadioListTile<Gender>(
        fillColor: WidgetStatePropertyAll<Color>(
          appColors.grey767676.withAlpha(150),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        title: Text(value.value, style: listTitleTileStyle),
        value: value,
        groupValue: _prefence,
        onChanged: onChangedValue,
        controlAffinity: ListTileControlAffinity.trailing,
      ),
    );
  }
}
