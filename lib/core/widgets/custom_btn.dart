import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBtn extends StatelessWidget {
  const CustomBtn({super.key,required this.onPressed, required this.text, required this.colorBtn, required this.colorText});
  final void Function()? onPressed;
 final String text;
 final Color colorBtn;
  final Color colorText;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorBtn,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.r),
          ),
        ),
          onPressed: onPressed,
          child: Text(text,
            style: TextStyle(
            fontSize: 17.sp,
            fontWeight: FontWeight.w500,
              color: colorText,
           ),
          )
      ),
    );
  }
}
