import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../gen/assets.gen.dart';
import '../../../../core/core.dart' show YBox, appColors, DimsExtension;

class IndustryDropDownWidget extends StatelessWidget {
  const IndustryDropDownWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Industry',
          style: TextStyle(
            color: appColors.inputDecoration,
            letterSpacing: .5,
          ),
        ),
        const YBox(4),
        Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: appColors.greyF6F6F6,
            borderRadius: BorderRadius.circular(6),
          ),
          child: DropdownMenu(
            initialSelection: 1,
            trailingIcon: SvgPicture.asset(
              Assets.icons.linearIcons.arrowDownIcon,
            ),
            selectedTrailingIcon: Transform.flip(
              flipY: true,
              child: SvgPicture.asset(
                Assets.icons.linearIcons.arrowDownIcon,
              ),
            ),
            width: 343.dx,
            // TODO: Fix menue styling
            menuStyle: MenuStyle(),
            dropdownMenuEntries: const [
              // ! Build Out the Model for more entries ~ Use enum construction
              DropdownMenuEntry(value: 1, label: 'Product Designer'),
              DropdownMenuEntry(value: 2, label: 'Product Engeeneer'),
              DropdownMenuEntry(value: 3, label: 'Full Stack'),
              DropdownMenuEntry(value: 4, label: 'Project manager'),
            ],
          ),
        ),
      ],
    );
  }
}
