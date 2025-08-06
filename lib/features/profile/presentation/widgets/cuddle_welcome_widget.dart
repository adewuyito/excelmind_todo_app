import 'package:flutter/material.dart';

import '../../../../gen/fonts.gen.dart';
import '../../../../core/core.dart' show appColors, CuddleString;
import '../../../../common/commons.dart' show BaseText, RichTextWidget;

class CuddleWelcomeWidget extends StatelessWidget {
  const CuddleWelcomeWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {        
    return RichTextWidget(
      styleForAll: TextStyle(color: appColors.black),
      textAlign: TextAlign.center,
      texts: [
        BaseText.plain(
          text: 'Welcome to Cuddle',
          style: const TextStyle(
            fontFamily: FontFamily.athletics,
            fontWeight: FontWeight.w800,
            fontSize: 24,
          ),
        ),
        BaseText.plain(
          text: '\n\n${CuddleString.onboardingMessage}',
          style: TextStyle(
            fontFamily: FontFamily.generalSans,
            fontSize: 14,
            fontWeight: FontWeight.normal,
            color: appColors.grey767676,
          ),
        ),
      ],
    );
  }
}
