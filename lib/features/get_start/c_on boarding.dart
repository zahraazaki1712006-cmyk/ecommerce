import 'package:e_commerce/core/helper/my_navigator.dart';
import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/features/auth/presentation/views/launch_welcome_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/widgets/custom_btn.dart';
import '../../core/widgets/custom_svg_wrapper.dart';

class C_OnBoarding extends StatelessWidget {
  const C_OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            height: 852.h,
            width: double.infinity,
            child: Image.asset(AppAssets.coffee,fit: BoxFit.cover,),
          ),
          Positioned(
             bottom: 0,
              right: 0,
              left: 0,
              child: Container(
                height: 350.h,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.all(Radius.circular(20.r),)
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 15.h,),
                    IconButton(onPressed:(){}, icon: CustomSvgWrapper(path: AppAssets.deliverBoy)),
                    SizedBox(height: 5.h,),
                    Text('Fast Delivery',
                        textAlign: TextAlign.center
                        ,style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w900,
                          color: AppColors.orangeBase,
                        )),
                    SizedBox(height: 7.h,),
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
                      padding: const EdgeInsets.symmetric(horizontal: 100),
                      child: CustomBtn(onPressed: (){goTo(context, toPage: LaunchWelcomeScreen());}, text: 'Get Started', colorBtn: AppColors.orangeBase, colorText: AppColors.white,),
                    )
                  ],
                ),
              ))
        ],
      ),
    );
  }
}
