import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/cubit/cart_cubit/cubit_cart.dart';
import '../../../../core/models/card_item.dart';
import '../../../../core/utils/app_colors.dart';

class CheckoutProductCard extends StatelessWidget {
  const CheckoutProductCard({super.key,required this.item,
    required this.cubit,
  });

  final CartItem item;
  final CartCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: Image.network(
                item.product.imagePath ?? "",
                width: 120.w,
                height:100.h,
                fit: BoxFit.fill,
              ),
            ),
            SizedBox(width: 5,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.product.name ?? '',style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 18.sp,
                      color: AppColors.black
                  ),),
                  SizedBox(height:10),
                  Text('${cubit.cart.length}item',style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 15.sp,
                      color: AppColors.black.withAlpha(100)
                  ),
                  ),
               ]
             ),
          ),
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  '\$${(item.product.price ?? 0) * item.quantity}',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 20.sp,
                    color: AppColors.orangeBase,
                  ),
                ),
              ],
            ),
      ]
    ),
    const Divider(color: Color(0xffFFD8C7),),
      ],
    );
  }
}
