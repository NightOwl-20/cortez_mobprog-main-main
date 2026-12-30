import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  final String buttonName;
  final VoidCallback onPressed;
  final String buttonType;

  const CustomButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.buttonType = 'elevated',
  });

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(
      horizontal: ScreenUtil().setWidth(30),
      vertical: ScreenUtil().setHeight(10),
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    );
    final label = CustomText(
      text: buttonName,
      fontSize: ScreenUtil().setSp(12),
      color: Colors.black,
    );

    if (buttonType == 'outlined') {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: padding,
          shape: shape,
          side: const BorderSide(color: Colors.black),
        ),
        child: label,
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(padding: padding, shape: shape),
      child: label,
    );
  }
}