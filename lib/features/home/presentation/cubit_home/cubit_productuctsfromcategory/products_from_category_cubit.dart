import 'package:e_commerce/features/home/data/repo.dart';
import 'package:e_commerce/features/home/presentation/cubit_home/cubit_productuctsfromcategory/products_from_category_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetProductsFromCategoryCubit extends Cubit<GetProductsFromCategoryState> {
  GetProductsFromCategoryCubit() : super(GetProductsFromCategoryInitial());

   RepoHome itemsRepo=RepoHome();
  Future<void> getProductsFromCategory({required int id}) async {
    emit(GetProductsFromCategoryLoading());
    var result = await itemsRepo.getProductsFromCategories(id: id);

    result.fold(
          (error) {
        emit(GetProductsFromCategoryError(error: error));
      },
          (success) {
        emit(GetProductsFromCategorySuccess(products: success));
      },
    );
  }
}