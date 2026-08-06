import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/widgets/custom_svg_wrapper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/helper/my_navigator.dart';
import '../../data/models/category_model.dart';
import '../../data/models/model_bestseller.dart';
import '../../presentation/views/product_details_view.dart';

class BestsellerProductCard extends StatelessWidget {
  final Product product;

  const BestsellerProductCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(
      onTap: (){
        goTo(
          context,
          toPage: ProductDetailsView(
            product: product,
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: Image.network(
                product.imagePath ?? "",
                width: double.infinity,
                height: 350.h,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(height: 12.h),

            Row(
              children: [

                Expanded(
                  child: Text(
                    product.name ?? "",
                    style: TextStyle(
                        fontSize: 23.sp,
                        fontWeight: FontWeight.w900,
                        color: AppColors.black
                    ),
                  ),
                ),

                Icon(Icons.circle,size:5,color: AppColors.orangeBase),
                SizedBox(width: 5,),
                Container(
                  margin: EdgeInsets.all(3),
                  height: 25,
                  width: 40,
                  decoration: BoxDecoration(
                    color: AppColors.orangeBase
                    ,borderRadius: BorderRadius.circular(40.r),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "${product.rating}",style: TextStyle(
                          color: AppColors.font2,
                          fontSize: 12,
                          fontWeight: FontWeight.w500
                      ),),
                      SvgPicture.asset(AppAssets.star)
                    ],
                  ),
                ),

                Spacer(),

                Text(
                  "\$${product.price}",
                  style: TextStyle(
                      color:AppColors.orangeBase,
                      fontWeight: FontWeight.w500,
                      fontSize: 17
                  ),
                )
              ],
            ),

            SizedBox(height:6),

            Text(
              product.description ?? "",
              style: TextStyle(
                  color: AppColors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w400
              ),
            ),

            SizedBox(height:18),

            Divider(color: Color(0xffFFD8C7),)

          ],
        ),
      ),
    );
  }
}

