import 'package:e_commerce/core/helper/my_navigator.dart';
import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/widgets/custom_btn.dart';
import 'package:e_commerce/core/widgets/custom_svg_wrapper.dart';
import 'package:e_commerce/features/get_start/c_on%20boarding.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/utils/app_colors.dart';

class B_OnBoarding extends StatelessWidget {
  const B_OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            height: 852.h,
            width: double.infinity.w,
            child: Image.asset(AppAssets.dissert,fit: BoxFit.cover,),
          ),
          Positioned(
            bottom: 0,
              left: 0,
              right: 0,
              child: Container(
              height: 350.h,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.all(Radius.circular(20.r)),
              ),
                child:  Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 12.h,),
                    CustomSvgWrapper(path: AppAssets.cardIcon),
                    SizedBox(height: 8.h,),
                    Text('Easy Payment',
                        textAlign: TextAlign.center
                        ,style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w900,
                          color: AppColors.orangeBase,
                        )),
                    SizedBox(height: 9.h,),
                    Text('Lorem ipsum dolor sit amet, conse ctetur\n  adipiscing elit, sed do eiusmod tempor\n incididunt ut labore et dolore magna.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize:14.sp,
                        color: AppColors.black,
                      ),
                    ),
                    SizedBox(height: 10.h,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 80),
                      child: CustomBtn(onPressed: (){
                        goTo(context, toPage: C_OnBoarding());
                      }, text: 'Next', colorBtn: AppColors.orangeBase, colorText: AppColors.white,),
                    )
                  ],
                ),
             )
          ),
          Positioned(
              top: 10.h,
              right:15.w ,
              child:Row(
                children: [
                  Text('Skip',style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize:15.sp,
                      color: AppColors.orangeBase
                  ),),
                  SizedBox(width: 3.w,),
                  IconButton(icon: CustomSvgWrapper(path: AppAssets.nextArrow),onPressed: (){goTo(context, toPage: C_OnBoarding());},)
                ],
              )),
        ],
      ),
    );
  }
}
