import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/features/home/data/models/category_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helper/my_navigator.dart';
import '../../presentation/views/product_details_view.dart';


class FoodCard extends StatelessWidget {
  const FoodCard({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        goTo(
          context,
          toPage: ProductDetailsView(
            product: product,
          ),
        );
      },
      child: SizedBox(
        height: 120,
        width: 60,
        child: Stack(
          children: [
      
            ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: Image.network(
                product.imagePath ?? '',
                fit: BoxFit.cover,
                width: 60,
                height: 120,
              )
            ),
            Positioned(
                 bottom: 0,
                right: 0,
                child:Padding(
                  padding:  EdgeInsets.only(
                    top: 12.h,
                    left: 8.w,
                    bottom: 20.h
                  ),
                  child: Container(
      
      
                      decoration: BoxDecoration(
                        color:AppColors.orangeBase,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30.r),
                          bottomLeft: Radius.circular(30.r),
                        ),
                      ),
                     alignment: Alignment.center,
                     child: Text(
                      '\$${product.price ?? 0}',
                         style: TextStyle(
                       fontSize: 12.sp,
                       fontWeight: FontWeight.w400,
                       color: AppColors.font2
                     ),),
                  ),
                ) )
          ],
        ),
      ),
    );
  }
}
