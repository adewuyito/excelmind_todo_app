import 'package:flutter/material.dart';

import '../../../../gen/fonts.gen.dart';
import '../../../../core/core.dart' show appColors;

class ProfileCheckboxWidget extends StatelessWidget {
  const ProfileCheckboxWidget({
    super.key,
    required this.isToggled,
  });

  final bool isToggled;

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: isToggled,
      onChanged: (value) {},
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: const EdgeInsets.all(0),
      checkboxShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
        side: BorderSide(width: 1, color: appColors.greyF6F6F6),
      ),
      title: Text(
        'Visible on my profile',
        style: TextStyle(
          fontSize: 12,
          fontFamily: FontFamily.generalSans,
          fontWeight: FontWeight.w500,
          color: appColors.black,
        ),
      ),
    );
  }
}

// ? Send the settings provider through the widget to get implementation data
