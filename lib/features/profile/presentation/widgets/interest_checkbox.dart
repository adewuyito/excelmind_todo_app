import 'package:flutter/material.dart';

import '../../../../gen/fonts.gen.dart';
import '../../../../core/core.dart' show appColors, padding, DimsExtension;

class InterestCheckbox extends StatelessWidget {
  const InterestCheckbox({
    super.key,
    required this.interest,
    required this.value,
    this.onChangedValue,
  });

  final bool value;
  final String interest;
  final void Function(bool?)? onChangedValue;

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
      child: CheckboxListTile(
        checkboxShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
          side: BorderSide(width: 1, color: appColors.greyF6F6F6),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(interest, style: listTitleTileStyle),
        value: value,
        onChanged: onChangedValue,
        controlAffinity: ListTileControlAffinity.trailing,
      ),
    );
  }
}
