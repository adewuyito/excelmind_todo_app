import 'package:flutter/material.dart';

import '../../../../gen/fonts.gen.dart';
import '../../../../core/core.dart'
    show appColors, padding, IndexedIterable, StringExtensions;
import '../../domain/enums.dart' show Interest, InterestCategory;


class InterestChipWidget extends StatelessWidget {
  const InterestChipWidget({
    super.key,
    required this.interestCategory,
  });

  final InterestCategory interestCategory;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          interestCategory.name.capitalize,
          style: const TextStyle(
            fontSize: 18,
            fontFamily: FontFamily.athletics,
            fontWeight: FontWeight.w700,
            height: 1.7,
          ),
        ),
        Wrap(
          spacing: 8,
          children: [
            ...Interest.getByClass(interestCategory).mapIndexed(
              (interest, index) => FilterChip(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: padding,
                ),
                color: WidgetStatePropertyAll(appColors.greyF6F6F6),
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: appColors.transparent),
                  borderRadius: BorderRadius.circular(100),
                ),
                avatar: Text(interest.avatar),
                label: Text(
                  interest.label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: appColors.black,
                  ),
                ),
                onSelected: (value) {},
              ),
            ),
          ],
        ),
      ],
    );
  }
}
