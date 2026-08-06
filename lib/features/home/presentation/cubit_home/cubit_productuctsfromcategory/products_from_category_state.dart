import 'package:e_commerce/core/network/error_model.dart';

import '../../../data/models/category_model.dart';

abstract class GetProductsFromCategoryState {}

 class GetProductsFromCategoryInitial extends GetProductsFromCategoryState {}
 class GetProductsFromCategoryLoading extends GetProductsFromCategoryState {}
 class GetProductsFromCategorySuccess extends GetProductsFromCategoryState {
   List<Product> products;
  GetProductsFromCategorySuccess({required this.products});
}
 class GetProductsFromCategoryError extends GetProductsFromCategoryState {
   ErrorModel error;
  GetProductsFromCategoryError({required this.error});
}