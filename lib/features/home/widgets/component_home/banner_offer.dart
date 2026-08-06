import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BannerOffer extends StatelessWidget {
  const BannerOffer({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r)
        ),
        margin:EdgeInsets.all(5) ,
        width: double.infinity,
        height: 128,
        child: Row(
          children: [
            Container(
              width: 180,
              height: 128,
              decoration: BoxDecoration(
                color: AppColors.orangeBase,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  bottomLeft: Radius.circular(20.r)
                )
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Experience our \ndelicious new dish',
                  textAlign: TextAlign.center
                  ,style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                      color:AppColors.font2
                    ),),
                  SizedBox(height: 6,),
                  Text('30% OFF',
                    textAlign: TextAlign.center

                    ,style: TextStyle(
                      fontSize: 32.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.font2
                    ),),
      
                ],
              ),
            ),
            Expanded(child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20.r),
                  bottomRight:  Radius.circular(20.r)
                ),
                child: Image.asset(AppAssets.pizza,height:128 ,fit:BoxFit.cover,))),
      
          ],
        ),
      );
  }
}
