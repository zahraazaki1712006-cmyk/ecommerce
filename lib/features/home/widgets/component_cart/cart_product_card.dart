import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/cubit/cart_cubit/cubit_cart.dart';
import '../../../../core/models/card_item.dart';

class CartProductCard extends StatelessWidget {
  const CartProductCard({
    super.key,
    required this.item,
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
                    fontSize: 20.sp,
                    color: AppColors.black
                  ),),
                  SizedBox(height:10),
                  Text('\$${item.product.price}',style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 18.sp,
                      color: AppColors.black.withAlpha(50)
                  ),
                  ),
                ],
              ),
            ),

            IconButton(
              onPressed: () {
                cubit.removeCart(item.product);
              },
              icon: const Icon(Icons.delete_outline,color: Color(0xffE95322),),
            ),
          ],
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.orange
                  .withAlpha(30),
              child: IconButton(
                onPressed: () {
                  cubit.decrement(item);
                },
                icon: Icon(
                  Icons.remove,
                  color: AppColors.orangeBase,
                ),
              ),
            ),

            SizedBox(width: 12),

            Text(
              "${item.quantity}",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(width: 12),

            CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.orangeBase,
              child: IconButton(
                onPressed: () {
                  cubit.increment(item);
                },
                icon: Icon(
                  Icons.add,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),

        const Divider(color: Color(0xffFFD8C7),),
      ],
    );
  }
}