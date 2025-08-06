import 'package:flutter/material.dart';

import '../../../../gen/fonts.gen.dart';
import '../../domain/enums.dart' show Sex;
import '../../../../core/core.dart' show appColors, padding, DimsExtension;

class SexRadioWidget extends StatelessWidget {
  const SexRadioWidget({
    super.key,
    required Sex? sex,
    required this.value,
    this.onChangedValue,
  }) : _sex = sex;

  final Sex? _sex;
  final Sex value;
  final void Function(Sex?)? onChangedValue;

  final TextStyle listTitleTileStyle = const TextStyle(
    fontFamily: FontFamily.athletics,
    fontSize: 16,
    fontWeight: FontWeight.w700,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.only(bottom: padding),
      height: 60.dx,
      decoration: BoxDecoration(
        color: appColors.greyF6F6F6,
        borderRadius: BorderRadius.circular(16),
      ),
      child: RadioListTile<Sex>(
        fillColor: WidgetStatePropertyAll<Color>(
          appColors.grey767676.withAlpha(150),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        title: Text(value.value, style: listTitleTileStyle),
        value: value,
        groupValue: _sex,
        onChanged: onChangedValue,
        controlAffinity: ListTileControlAffinity.trailing,
      ),
    );
  }
}
