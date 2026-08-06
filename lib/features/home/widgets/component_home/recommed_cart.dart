import 'package:e_commerce/features/home/data/models/model_recommend.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helper/my_navigator.dart';
import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/widgets/custom_svg_wrapper.dart';
import '../../data/models/category_model.dart';
import '../../presentation/views/product_details_view.dart';

class RecommendCart extends StatelessWidget {
  const RecommendCart({super.key, required this.products});
   final Product products;
  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap: () {
        goTo(
          context,
          toPage: ProductDetailsView(
            product: products,
          ),
        );
      },
      child: SizedBox(
        height: 140,
        width: 150,
        child: Stack(
          children: [

            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: Image.network(
                  products.imagePath??'',
                  fit: BoxFit.cover,
                  width: 150,
                  height: 140,
                ),
              ),
            ),

            Positioned(
                top: 0,
                left: 0,
                child: Padding(
                  padding: const EdgeInsets.only(
                      top: 10,
                      left: 13
                  ),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30.r)
                            ,color: AppColors.font2
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Row(
                            children: [
                              Text('5.0'
                                ,style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.black,
                                ),),
                              SizedBox(width: 5,),
                              CustomSvgWrapper(path: AppAssets.star)
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 5,),
                      Container(
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.font2
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: CustomSvgWrapper(path: AppAssets.like,height: 13,),
                        ),
                      )
                    ],
                  ),
                ))
            ,
            Positioned(
                bottom: 0,
                right: 0,
                child:Padding(
                  padding:  EdgeInsets.only(
                      top: 10,
                      left: 8,
                      bottom: 10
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
                    child: Text('\$${products.price ?? 0}',
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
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
