import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomFormText extends StatelessWidget {
  const CustomFormText({super.key, this.suffixIcon, required this.hintText,  this.obscureText=false, this.onTap, this.validator, required this.controller});
  final TextEditingController controller;
  final Widget? suffixIcon;
  final String hintText ;
  final bool obscureText;
  final VoidCallback? onTap;
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText,
      controller: controller,
      onTap: onTap,
      validator: validator,
      style: TextStyle(
        color: AppColors.black,
        fontWeight: FontWeight.w400,
        fontSize: 20.sp,
      ),
      decoration: InputDecoration(
        suffixIcon: suffixIcon,
        hintText: hintText,
        hintStyle: TextStyle(
          color: AppColors.black,
          fontSize: 14.sp,
          fontWeight: FontWeight.w200,
        ),
        fillColor:AppColors.yellowLight,
        filled: true,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20.r),
            borderSide: BorderSide(
              color:Color(0xffE9F6FE) ,
            )
        ),
        focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20.r),
        borderSide: BorderSide(
          color:Color(0xffE9F6FE) ,
        )
       ),
      ),
    );
  }
}
