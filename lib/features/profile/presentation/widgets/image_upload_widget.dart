import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../gen/assets.gen.dart';
import '../../../../core/core.dart' show appColors, DimsExtension;

// ! Incomplete - Fix to work with incoming image
class ImageUploadWidget extends StatelessWidget {
  const ImageUploadWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 165.dx,
        height: 212.dy,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
        ),
        child: Stack(
          children: [
            Container(
              width: 165.dx,
              height: 212.dy,
              color: appColors.greyF6F6F6,
            ),
            Align(
              alignment: Alignment.center,
              child: SvgPicture.asset(Assets.icons.miscIcons.cameraIcon),
            ),
            const Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: EdgeInsets.all(10),
                child: _GradientAddIcon(),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _GradientAddIcon extends StatelessWidget {
  const _GradientAddIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 15,
          height: 15,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: appColors.appGradient,
            ),
          ),
        ),
        SvgPicture.asset(
          Assets.icons.miscIcons.addIcon,
          width: 34,
          height: 34,
        ),
      ],
    );
  }
}
