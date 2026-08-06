import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../presentation/cubit_home/cubit_categories/categories_cubit.dart';
import '../../presentation/cubit_home/cubit_categories/categories_states.dart';
import '../../presentation/cubit_home/cubit_productuctsfromcategory/products_from_category_cubit.dart';
import 'category_card.dart'; // تأكدي من المسار الصح للـ Card

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GetCategoryCubit, GetCategoryState>(
      listener: (context, state) {
        if (state is GetCategorySuccess && state.categories.isNotEmpty) {
          final firstCategoryId = state.categories.first.id ?? 0;
          context.read<GetProductsFromCategoryCubit>().getProductsFromCategory(id: firstCategoryId);
        }
      },
      builder: (context, state) {
        if (state is GetCategoryLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is GetCategoryError) {
          return Center(
            child: Text(state.error.message ??''),
          );
        }

        if (state is GetCategorySuccess) {
          final categoryCubit = GetCategoryCubit.get(context);
          return SizedBox(
            height: 95.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: state.categories.length,
              separatorBuilder: (context, index) => SizedBox(width: 12.w),
              itemBuilder: (context, index) {
                final category = state.categories[index];
                final isSelected = (category.id == categoryCubit.selectedCategoryId);
                return CategoryCard(
                  category: category,
                  isSelected: isSelected,
                  onTap: () {
                    categoryCubit.selectCategory(category.id!);
                    context.read<GetProductsFromCategoryCubit>().getProductsFromCategory(id: category.id!);
                  },
                );
              },
            ),
          );
        }

        return const SizedBox();
      },
    );
  }
}