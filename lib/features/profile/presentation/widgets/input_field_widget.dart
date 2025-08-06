import 'package:flutter/material.dart';

export './linear_profile_progress_widget.dart';
export './circle_profile_progress_widget.dart';
import '../../../../core/core.dart' show YBox, appColors, inputBorderBase;

class InputFieldWidget extends StatelessWidget {
  const InputFieldWidget({
    super.key,
    this.helperText,
    required TextEditingController nameController,
    required this.hintText,
  }) : _nameController = nameController;

  final TextEditingController _nameController;
  final ValueNotifier<String> hintText;
  final String? helperText;

  @override
  Widget build(BuildContext context) {
    final _border = inputBorderBase.copyWith(
      borderRadius: BorderRadius.circular(8),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          helperText ?? '',
          style: TextStyle(
            color: appColors.inputDecoration,
            letterSpacing: .4,
          ),
        ),
        const YBox(4),
        TextField(
          controller: _nameController,
          decoration: InputDecoration(
            border: _border,
            focusedBorder: _border,
            enabledBorder: _border,
            hintText: hintText.value,
            hintStyle: TextStyle(
              color: appColors.inputDecoration,
            ),
          ),
          style: TextStyle(color: appColors.grey767676),
        ),
      ],
    );
  }
}
