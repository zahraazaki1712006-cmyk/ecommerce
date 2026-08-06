import 'package:e_commerce/core/cubit/cart_cubit/cart_state.dart';
import 'package:e_commerce/core/cubit/cart_cubit/cubit_cart.dart';
import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/widgets/custom_btn.dart';
import 'package:e_commerce/core/widgets/custom_svg_wrapper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helper/my_navigator.dart';
import '../../widgets/component_cart/cart_product_card.dart';
import 'checkout_view.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        backgroundColor: AppColors.yellow,
        body: BlocBuilder<CartCubit,CartState>(
          builder: (context,state) {
            final cubit= CartCubit.get(context);
           return Column(
              children: [
                SizedBox(height: 35,),
                Row(
                  children: [
                    IconButton(onPressed: () {},
                        icon: CustomSvgWrapper(path: AppAssets.arrowBack)),
                    SizedBox(width: 90.w,),
                    Text('Cart',
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 24.sp,
                          color: AppColors.font2
                      ),
                    )
                  ],
                ),
                SizedBox(height: 50.h,),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: AppColors.font2,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30.r),
                            topRight: Radius.circular(30.r)
                        )
                    ),
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 50,),
                            Text('You have ${cubit.cart.length}  items in the cart'
                            ,style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.black
                              ),
                            ),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                            itemCount: cubit.cart.length,
                            itemBuilder: (context, index) {
                              final item = cubit.cart[index];
                                        
                              return CartProductCard(
                                item: item,
                                cubit: cubit,
                              );
                            },
                            ),
                            SizedBox(height: 20,),
                            Row(
                              children: [
                                Text('Subtotal',
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 20.sp,
                                  color: AppColors.black
                                ),),
                                Spacer(),
                                Text('\$${cubit.subtotal()}',
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.black
                                ),)
                              ],
                            ),
                            SizedBox(height: 10,),
                            Row(
                              children: [
                                Text('Tax and Fees',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 20.sp,
                                      color: AppColors.black
                                  ),),
                                Spacer(),
                                Text('\$${cubit.tax()}',
                                  style: TextStyle(
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.black
                                  ),)
                              ],
                            ),
                            SizedBox(height: 10,),
                            Row(
                              children: [
                                Text('Delivery',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 20.sp,
                                      color: AppColors.black
                                  ),),
                                Spacer(),
                                Text('\$${cubit.delivery()}',
                                  style: TextStyle(
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.black
                                  ),)
                              ],
                            ),
                            SizedBox(height: 10,),
                            Row(
                              children: [
                                Text('Total',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 20.sp,
                                      color: AppColors.black
                                  ),),
                                Spacer(),
                                Text('\$${cubit.total()}',
                                  style: TextStyle(
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.black
                                  ),)
                              ],
                            ),
                            SizedBox(height: 50,),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 40),
                              child: CustomBtn(
                               onPressed: (){
                                goTo(
                                  context,
                                  toPage: const CheckoutView(),
                                );
                              }, text: 'Checkout',
                                  colorBtn: AppColors.yellow,
                                  colorText: AppColors.orangeBase),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                )

              ],
            );
          }),
    );
  }
}
