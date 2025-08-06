import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../gen/fonts.gen.dart';
import '../../../../core/core.dart' show appColors, DimsExtension;

// ! Incomplete
class AgeInputField extends StatelessWidget {
  const AgeInputField({
    String inputHint = 'D',
    super.key,
  }) : _inputHint = inputHint;

  final String _inputHint;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      width: 22.dx,
      height: 50.dy,
      child: TextFormField(
        onSaved: (value_1) {
          // TODO: Work on onsaved logic
        },
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontFamily: FontFamily.generalSans,
          fontSize: 14,
          height: 2,
        ),
        inputFormatters: [
          LengthLimitingTextInputFormatter(1),
          FilteringTextInputFormatter.digitsOnly
        ],
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.all(0),
          fillColor: appColors.transparent,
          hintText: _inputHint,
          border: InputBorder.none,
          enabledBorder: UnderlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(
              color: appColors.lightGreyAAABAD,
              width: 1,
            ),
          ),
          errorBorder: UnderlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(
              color: appColors.lightGreyAAABAD,
              width: 1,
            ),
          ),
        ),
        onChanged: (value) {
          if (value.length == 1) {
            FocusScope.of(context).nextFocus();
          }
          if (value.isEmpty) {
            FocusScope.of(context).previousFocus();
          }
        },
      ),
    );
  }
}

class InputDividerWidget extends StatelessWidget {
  const InputDividerWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        '/',
        style: TextStyle(
          fontSize: 16,
          color: appColors.lightGreyAAABAD,
        ),
      ),
    );
  }
}
