import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/features/home/presentation/views/home_view.dart';
import 'package:e_commerce/features/home/presentation/views/search_view.dart';
import 'package:e_commerce/features/home/widgets/componnent_menu/products_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/cubit/cart_cubit/cubit_cart.dart';
import '../../../../core/helper/my_navigator.dart';
import '../../../../core/utils/app_assets.dart';
import '../../../../core/widgets/custom_svg_wrapper.dart';
import '../../../../core/widgets/search_form.dart';
import '../../data/repo.dart';
import '../../widgets/componnent_menu/category_section.dart';
import '../cubit_home/cubit_categories/categories_cubit.dart';
import '../cubit_home/cubit_productuctsfromcategory/products_from_category_cubit.dart';

class MenuViews extends StatelessWidget {
  const MenuViews({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
          GetCategoryCubit()
            ..getCategory(),
        ),
        BlocProvider(
          create: (context) =>
              GetProductsFromCategoryCubit(),
        ),
      ],

      child: Scaffold(
          backgroundColor: AppColors.yellow,
          body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 45,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(child: SearchForm(onTap: () {goTo(context, toPage: SearchView());},)),
                      SizedBox(width: 13,),
                      CircleAvatar(
                        backgroundColor: AppColors.font2,
                        child: IconButton(onPressed: () {},
                            icon: CustomSvgWrapper(path: AppAssets.shopcycle)),
                      )
                    ],
                  ),
                )
                , SizedBox(height: 17,),
                Expanded(
                  child: SingleChildScrollView(
                    child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                            color: AppColors.font2,
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(30.r),
                                topRight: Radius.circular(30.r)
                            )
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                              children: [
                                SizedBox(height: 30,),
                                CategoriesSection(),
                                SizedBox(height: 30,),
                                ProductsSection()
                              ]
                          ),
                        )
                    ),
                  ),
                ),
              ]
          ),
      bottomNavigationBar: Container(
        margin: EdgeInsets.only(
          left: 0,
          right: 0,
          bottom: 0,
        ),
        height: 75.h,
        decoration: BoxDecoration(
          color: AppColors.orangeBase,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25.r),
            topRight: Radius.circular(25.r),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              onPressed: () {
                goTo(
                  context,
                  toPage: HomeView(),
                );
              },
              icon: Icon(
                Icons.home_outlined,
                color: Colors.white,
                size: 30,
              ),
            ),

            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.room_service_outlined,
                color: Colors.white,
                size: 30,
              ),
            ),

            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.person_outline,
                color: Colors.white,
                size: 30,
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }
}
