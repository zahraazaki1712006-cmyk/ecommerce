import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/widgets/custom_svg_wrapper.dart';
import 'package:e_commerce/features/home/presentation/cubit_home/cubit_bestseller/cubit__bestseller.dart';
import 'package:e_commerce/features/home/presentation/cubit_home/cubit_bestseller/state_bestseller.dart';
import 'package:e_commerce/features/home/presentation/cubit_home/cubit_recommed/recommend_cubit.dart';
import 'package:e_commerce/features/home/presentation/cubit_home/cubit_recommed/recommend_state.dart';
import 'package:e_commerce/features/home/widgets/component_home/recommed_cart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RecommendSection extends StatelessWidget {
  const RecommendSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RecommendCubit()..RecommendProducts(),
      child:  BlocBuilder<RecommendCubit,RecommendState>(
         builder: (context, state) {
           if (state is RecommendLoadingState) {
            return const Center(
             child: CircularProgressIndicator(),
            );
             }

           if (state is RecommendErrorState) {
             return Center(
               child: Text(state.errorModel.message),
                  );
               }

           if (state is RecommendSuccessState) {
               return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Recommend',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w800,
                color: AppColors.black
               ),
              ),
              GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.product.length,
            itemBuilder: (context,index)=>RecommendCart( products:state.product[index]),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.2,
                ),
            )
            ,
            ]
          );
           }
           return const SizedBox();

         },
        )

    );
  }
}
