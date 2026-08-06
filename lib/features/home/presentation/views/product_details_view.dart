import 'package:e_commerce/core/helper/my_navigator.dart';
import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/widgets/custom_btn.dart';
import 'package:e_commerce/core/widgets/custom_svg_wrapper.dart';
import 'package:e_commerce/features/home/data/models/category_model.dart';
import 'package:e_commerce/features/home/presentation/views/cart_view.dart';
import 'package:e_commerce/features/home/presentation/views/menu_views.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/cubit/cart_cubit/cubit_cart.dart';
import '../cubit_home/cubit_productdetails/product_details_cubit.dart';
import '../cubit_home/cubit_productdetails/product_details_state.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({super.key,required this.product});
  final Product product;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => ProductDetailsCubit(isFavorite: product.isFavorite ?? false,),
      child:BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
       builder: (context, state) {
         final cubit = ProductDetailsCubit.get(context);
         return Scaffold(
           backgroundColor: AppColors.yellow,
           body: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Row(
                   children: [
                     IconButton(onPressed: () {goTo(context, toPage: MenuViews());},
                         icon: CustomSvgWrapper(path: AppAssets.arrowBack)),
                     SizedBox(width: 30,),
                     Text(product.name ?? '',
                       style: TextStyle(
                           fontWeight: FontWeight.w700,
                           fontSize: 25,
                           color: AppColors.black
                       ),),
                     SizedBox(width: 5,),
                     Icon(Icons.circle, size: 5, color: AppColors.orangeBase),
                     Spacer(),
                     IconButton(
                       onPressed: () {
                         cubit.addToFavorite(
                           id: product.id!,
                         );
                       },
                       icon: CircleAvatar(
                         backgroundColor:
                            cubit.isFavorite
                             ? Colors.white
                             : Colors.red,
                         child: Icon(
                                cubit.isFavorite
                               ? Icons.favorite
                               : Icons.favorite_border,
                           color:
                               cubit.isFavorite
                               ? Colors.red
                               : Colors.white,
                         ),
                       ),
                     ),
                   ],
                 ),
                 Padding(
                   padding: const EdgeInsets.symmetric(horizontal: 30),
                   child: Container(
                     margin: EdgeInsets.all(3),
                     height: 25,
                     width: 40,
                     decoration: BoxDecoration(
                       color: AppColors.orangeBase
                       , borderRadius: BorderRadius.circular(40.r),
                     ),
                     child: Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         Text(
                           "${product.rating}", style: TextStyle(
                             color: AppColors.font2,
                             fontSize: 12,
                             fontWeight: FontWeight.w500
                         ),),
                         SvgPicture.asset(AppAssets.star)
                       ],
                     ),
                   ),
                 ),
                 SizedBox(height: 10,),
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
                             padding: const EdgeInsets.symmetric(
                                 horizontal: 20),
                             child: Column(
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                 children: [
                                   SizedBox(height: 30,),
                                   ClipRRect(
                                     borderRadius: BorderRadius.circular(20.r),
                                     child: Image.network(
                                       product.imagePath ?? "",
                                       width: double.infinity,
                                       height: 321.h,
                                       fit: BoxFit.fill,
                                     ),
                                   ),
                                   SizedBox(height: 30,),
                                   Row(
                                     children: [
                                       Text(
                                           "\$${product.price}",
                                           style: TextStyle(
                                               color: AppColors.orangeBase,
                                               fontWeight: FontWeight.w900,
                                               fontSize: 30
                                           )),
                                       Spacer(),
                                       Row(
                                         children: [
                                           CircleAvatar(
                                             radius: 18,
                                             backgroundColor: Colors.orange.withAlpha(30),
                                             child: IconButton(
                                               onPressed: () {
                                                 cubit.decrement();
                                               },
                                               icon: Icon(
                                                 Icons.remove,
                                                 color: AppColors.orangeBase,
                                               ),
                                             ),
                                           ),

                                           SizedBox(width: 12),

                                           Text(
                                             "${cubit.quantity}",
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
                                                 cubit.increment();
                                               },
                                               icon: Icon(
                                                 Icons.add,
                                                 color: Colors.white,
                                               ),
                                             ),
                                           ),
                                         ],
                                       ),
                                     ],
                                   ),
                                   SizedBox(height: 30,),
                                   Text(product.description ?? '',
                                     style: TextStyle(
                                       fontWeight: FontWeight.w500,
                                       fontSize: 16.sp,
                                       color: AppColors.black,
                                     ),),

                                   SizedBox(height: 30,),
                                   Padding(
                                     padding: const EdgeInsets.symmetric(horizontal: 20),
                                     child: CustomBtn(
                                       onPressed: () {
                                         context.read<CartCubit>().addCart(product, cubit.quantity,);
                                         goTo(context, toPage: CartView());
                                       },
                                       text: 'Add to Cart',
                                       colorBtn: AppColors.orangeBase,
                                       colorText: AppColors.font2,
                                     ),
                                   )
                                 ]
                             )
                         ),
                       ),
                     )
                 )
               ]
           ),
         );
       },)
);
}
}


