import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/widgets/custom_svg_wrapper.dart';
import '../../../../core/widgets/search_form.dart';
import '../../widgets/componnent_menu/product_cart.dart';
import '../cubit_home/cubit_search/search_cubit.dart';
import '../cubit_home/cubit_search/search_state.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchCubit(),
      child: BlocBuilder<SearchCubit, SearchState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.yellow,
            body: Column(
              children: [
                SizedBox(height: 45),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: SearchForm(
                          onChanged: (value) {
                            SearchCubit.get(context).search(value);
                          },
                        ),
                      ),
                      SizedBox(width: 5,),
                      CircleAvatar(
                        backgroundColor: AppColors.font2,
                        child: IconButton(
                          onPressed: () {},
                          icon: CustomSvgWrapper(
                            path: AppAssets.shopcycle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20,),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 30),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.font2,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30.r),
                        topRight: Radius.circular(30.r),
                      ),
                    ),
                    child: Builder(
                      builder: (_) {
                        if (state is SearchLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (state is SearchError) {
                          return Center(
                            child: Text(state.error.message),
                          );
                        }

                        if (state is SearchSuccess) {
                          return ListView.builder(
                            itemCount: state.products.length,
                            itemBuilder: (_, index) {
                              return ProductCard(
                                product: state.products[index],
                              );
                            },
                          );
                        }

                        return const SizedBox();
                      },
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
