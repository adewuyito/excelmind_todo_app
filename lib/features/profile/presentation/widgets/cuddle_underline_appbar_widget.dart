import '../../../../core/core.dart';
import 'package:flutter/material.dart';

class UnderlinedAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final Color? underlineColor;
  final double underlineHeight;
  final Widget? leading;
  final List<Widget>? actions;
  final bool? centerTitle;

  const UnderlinedAppBar({
    super.key,
    this.title,
    this.underlineColor,
    this.underlineHeight = .33,
    this.leading,
    this.actions,
    this.centerTitle,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: leading,
      actions: actions,
      title: title,
      centerTitle: centerTitle,
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(underlineHeight),
        child: Container(
          color: underlineColor ?? appColors.appbarUnderline,
          height: underlineHeight,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + underlineHeight);
}
