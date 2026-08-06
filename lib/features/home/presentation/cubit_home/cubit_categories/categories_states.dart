import 'package:e_commerce/core/network/error_model.dart';
import 'package:e_commerce/features/home/data/models/category_model.dart';

abstract class GetCategoryState {}

final class GetCategoryInitial extends GetCategoryState {}

final class GetCategoryLoading extends GetCategoryState {}

final class GetCategorySuccess extends GetCategoryState {
  final List<CategoriesModels> categories;

  GetCategorySuccess({required this.categories});
}

final class GetCategoryError extends GetCategoryState {
  final ErrorModel error;

  GetCategoryError({required this.error});
}