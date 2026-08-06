// import 'package:e_commerce/core/helper/my_navigator.dart';
// import 'package:e_commerce/core/utils/app_colors.dart';
// import 'package:e_commerce/features/home/presentation/cubit_home/cubit_favorite/favorite_cubit.dart';
// import 'package:e_commerce/features/home/presentation/cubit_home/cubit_favorite/favorite_state.dart';
// import 'package:e_commerce/features/home/presentation/views/home_view.dart';
// import 'package:e_commerce/features/home/widgets/bestseller_component/bestseller_product_card.dart';
// import 'package:e_commerce/features/home/widgets/favorite_compnent/favorite_product_card.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../core/utils/app_assets.dart';
// import '../../../../core/widgets/custom_svg_wrapper.dart';
// import '../cubit_home/cubit_bestseller/cubit__bestseller.dart';
// import '../cubit_home/cubit_bestseller/state_bestseller.dart';
//
// class FavoriteView extends StatelessWidget {
//   const FavoriteView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => FavoriteCubit()..getFavoriteProducts(allProducts),
//       child: BlocBuilder<FavoriteCubit, FavoriteState>(
//         builder: (context, state) {
//           if (state is FavoriteLoadingState) {
//             return const Center(
//               child: CircularProgressIndicator(),
//             );
//           }
//           if (state is FavoriteErrorState) {
//             return Center(
//               child: Text(state.errorModel.message),
//             );
//           }
//
//           if (state is FavoriteSuccessState) {
//             return Scaffold(
//               backgroundColor: AppColors.yellow,
//               body: Column(
//                 children: [
//                   SizedBox(height: 35,),
//                   Row(
//                     children: [
//                       IconButton(onPressed: () {goTo(context, toPage: HomeView());},
//                           icon: CustomSvgWrapper(path: AppAssets.arrowBack)),
//                       SizedBox(width: 90.w,),
//                       Text('My Fav',
//                         style: TextStyle(
//                             fontWeight: FontWeight.w700,
//                             fontSize: 24.sp,
//                             color: AppColors.font2
//                         ),
//                       )
//                     ],
//                   ),
//                   SizedBox(height: 20.h,),
//                   Expanded(
//                       child: Container(
//                           width: double.infinity,
//                           decoration: BoxDecoration(
//                               color: AppColors.font2,
//                               borderRadius: BorderRadius.only(
//                                   topLeft: Radius.circular(30.r),
//                                   topRight: Radius.circular(30.r)
//                               )
//                           ),
//                           child: SingleChildScrollView(
//                               child: Padding(
//                                   padding: EdgeInsets.symmetric(horizontal: 30),
//                                   child: Column(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         SizedBox(height: 30,),
//                                         ListView.separated(
//                                           shrinkWrap: true,
//                                           physics: NeverScrollableScrollPhysics(),
//                                           itemCount: state.product.length,
//                                           itemBuilder: (context, index) => FavoriteProductCard(
//                                             product: state.product[index],
//                                           ),
//                                           separatorBuilder: (context, index) =>
//                                               SizedBox(width: 10.w),
//                                         )
//                                       ]
//                                   )
//                               )
//                           )
//                       )
//                   )
//                 ],
//               ),
//             );
//           }
//           return const SizedBox();
//         },
//       ),
//     );
//   }
// }