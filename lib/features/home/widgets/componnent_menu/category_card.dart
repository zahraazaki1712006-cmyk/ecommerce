import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import '../../data/models/category_model.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  final CategoriesModels category;
  final bool isSelected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30.r),
      child: Column(
        children: [
          Container(
            width: 60.w,
            height: 60.h,
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected
                  ? AppColors.orangeBase
                  : Colors.grey.shade100,
              border: isSelected
                  ? Border.all(color: AppColors.orangeBase, width: 2.w)
                  : null,
            ),
            child: Image.network(
              category.imagePath ?? '',
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(Icons.fastfood),
            ),
          ),

          SizedBox(height: 6.h),
          Text(
            category.title ?? '',
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: AppColors.black,
            ),
          ),
        ],
      ),
    );
  }
}