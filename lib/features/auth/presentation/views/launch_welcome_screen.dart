import 'package:e_commerce/core/helper/my_navigator.dart';
import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/widgets/custom_btn.dart';
import 'package:e_commerce/core/widgets/custom_svg_wrapper.dart';
import 'package:e_commerce/features/auth/presentation/views/login_views.dart';
import 'package:e_commerce/features/auth/presentation/views/register_views.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LaunchWelcomeScreen extends StatelessWidget {
  const LaunchWelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.orangeBase,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 180.h,),
          CustomSvgWrapper(path: AppAssets.welcomeScreen),
          SizedBox(height: 30.h,),
          Text(
            'Lorem ipsum dolor sit amet, consectetur\n adipiscing elit, sed do eiusmod.',
             textAlign: TextAlign.center,
             style: TextStyle(
               fontSize:14.sp ,
               fontWeight: FontWeight.w500,
               color:AppColors.white ,
             ),
          ),
          SizedBox(height: 43.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal:93),
            child: Column(
              children: [
                CustomBtn(
                  onPressed: (){goTo(context, toPage: LoginViews());},
                  text: 'Log In',
                  colorBtn: AppColors.yellow,
                  colorText: AppColors.orangeBase,),
                SizedBox(height: 4.h,),
                CustomBtn(
                  onPressed: (){goTo(context, toPage: RegisterViews());},
                  text: 'Sign Up',
                  colorBtn: AppColors.yellowLight,
                  colorText: AppColors.orangeBase,),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
