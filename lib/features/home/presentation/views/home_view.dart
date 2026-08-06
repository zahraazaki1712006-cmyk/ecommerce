import 'package:e_commerce/core/helper/my_navigator.dart';
import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/widgets/custom_svg_wrapper.dart';
import 'package:e_commerce/core/widgets/search_form.dart';
import 'package:e_commerce/features/home/presentation/views/favorite_view.dart';
import 'package:e_commerce/features/home/presentation/views/menu_views.dart';
import 'package:e_commerce/features/home/presentation/views/profile_view.dart';
import 'package:e_commerce/features/home/presentation/views/search_view.dart';
import 'package:e_commerce/features/home/widgets/component_home/banner_offer.dart';
import 'package:e_commerce/features/home/widgets/component_home/part_best_seller.dart';
import 'package:e_commerce/features/home/widgets/component_home/recommend_section.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors.yellow,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 45,),
             Padding(
               padding: const EdgeInsets.symmetric(horizontal: 20),
               child: Row(
                 children: [
                   Expanded(child: SearchForm(onTap: (){goTo(context, toPage: SearchView());},)),
                   SizedBox(width: 13,),
                   CircleAvatar(
                     backgroundColor: AppColors.font2,
                       child: IconButton(onPressed: (){}, icon: CustomSvgWrapper(path: AppAssets.shopcycle)),
                   )
                 ],
               ),
             ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text('Good Morning',style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: AppColors.font2
              ),),
            ),
            SizedBox(height: 1,)
            ,Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text("Rise and shine! It's breakfast time",style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize:13 ,
                color: AppColors.orangeBase
              ),),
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
                            topRight:Radius.circular(30.r)
                        )
                    ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        SizedBox(height: 30,),
                        BestSeller(),
                      SizedBox(height: 20,),
                        BannerOffer(),
                        SizedBox(height: 30,),
                        RecommendSection()
                      ]
                    ),
                  )
                ),
              ),
            )
          ],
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
              onPressed: () {},
              icon: Icon(
                Icons.home_outlined,
                color: Colors.white,
                size: 30,
              ),
            ),

            IconButton(
              onPressed: () {
                goTo(
                  context,
                  toPage: MenuViews(),
                );
              },
              icon: Icon(
                Icons.room_service_outlined,
                color: Colors.white,
                size: 30,
              ),
            ),

            IconButton(
              onPressed: () {goTo(context, toPage: ProfileView());},
              icon: Icon(
                Icons.person_outline,
                color: Colors.white,
                size: 30,
              ),
            ),
          ],
        ),
      ),

    );
  }
}
