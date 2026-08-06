import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchForm extends StatelessWidget {
  const SearchForm({
    super.key,
    this.controller,
    this.onTap,
    this.onChanged,
  });

  final TextEditingController? controller;
  final VoidCallback? onTap;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      onTap: onTap,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Search',
        hintStyle: const TextStyle(
          fontWeight: FontWeight.w300,
          fontSize: 12,
          color: Color(0xff676767),
        ),
        fillColor: AppColors.font2,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.r),
          borderSide: const BorderSide(
            color: Color(0xffFFFFFF),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.r),
          borderSide: const BorderSide(
            color: Color(0xffFFFFFF),
          ),
        ),
      ),
    );
  }
}
