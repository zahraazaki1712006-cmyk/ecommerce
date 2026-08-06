import 'package:e_commerce/features/home/widgets/componnent_menu/product_cart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../presentation/cubit_home/cubit_productuctsfromcategory/products_from_category_cubit.dart';
import '../../presentation/cubit_home/cubit_productuctsfromcategory/products_from_category_state.dart';

class ProductsSection extends StatelessWidget {
  const ProductsSection({super.key});

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<GetProductsFromCategoryCubit, GetProductsFromCategoryState>(
      builder: (context, state) {

        if(state is GetProductsFromCategoryLoading){
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        if(state is GetProductsFromCategorySuccess){

          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: state.products.length,
            itemBuilder: (_, index){
              return ProductCard(
                product: state.products[index],
              );

            },
          );
        }

        if(state is GetProductsFromCategoryError){
          return Center(
            child: Text(state.error.message ),
          );
        }

        return SizedBox();
      },
    );
  }
}