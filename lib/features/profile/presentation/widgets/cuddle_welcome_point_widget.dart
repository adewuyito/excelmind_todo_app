import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../gen/fonts.gen.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../core/core.dart' show XBox, appColors, vPadding;
import '../../../../common/commons.dart' show RichTextWidget, BaseText;

class CuddleWelcomePointWidget extends StatelessWidget {
  const CuddleWelcomePointWidget({
    super.key,
    required this.pointTitle,
    required this.pointBody,
  });

  final String pointTitle;
  final String pointBody;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SvgPicture.asset(Assets.icons.linearIcons.pointIcon),
        const XBox(vPadding),
        Expanded(
          child: RichTextWidget(
            styleForAll: TextStyle(color: appColors.black),
            textAlign: TextAlign.start,
            texts: [
              BaseText.plain(
                text: pointTitle,
                style: const TextStyle(
                  fontFamily: FontFamily.generalSans,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  height: 1.375,
                ),
              ),
              BaseText.plain(
                text: pointBody,
                style: TextStyle(
                  fontFamily: FontFamily.generalSans,
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                  color: appColors.grey767676,
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}
