import 'package:e_commerce/core/helper/my_navigator.dart';
import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/widgets/custom_svg_wrapper.dart';
import 'package:e_commerce/features/home/presentation/views/bestseller_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../presentation/cubit_home/cubit_bestseller/cubit__bestseller.dart';
import '../../presentation/cubit_home/cubit_bestseller/state_bestseller.dart';
import 'card.dart';

class BestSeller extends StatelessWidget {
  const BestSeller({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BestSellerCubit()..bestSellerProduct(),
      child: BlocBuilder<BestSellerCubit, BestSellerState>(
        builder: (context, state) {
          if (state is BestSellerLoadingState) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is BestSellerErrorState) {
            return Center(
              child: Text(state.errorModel.message),
            );
          }

          if (state is BestSellerSuccessState) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Best Seller',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          'View All',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 12.sp,
                            color: AppColors.orangeBase,
                          ),
                        ),
                        SizedBox(width: 9.w),
                        IconButton(
                          onPressed: () {goTo(context, toPage: BestsellerView());},
                          icon: CustomSvgWrapper(
                            path: AppAssets.nextArrow,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 5.h),
                SizedBox(
                  height: 110.h,
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    itemCount: state.products.length,
                    itemBuilder: (context, index) => FoodCard(
                      product: state.products[index],
                    ),
                    separatorBuilder: (context, index) =>
                        SizedBox(width: 10.w),
                  ),
                ),
              ],
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
