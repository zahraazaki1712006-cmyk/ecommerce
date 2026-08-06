import 'package:e_commerce/features/home/presentation/cubit_home/cubit_productdetails/product_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repo.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit({required bool isFavorite,})  : isFavorite = isFavorite, super(ProductDetailsInitial());
  static ProductDetailsCubit get(context) => BlocProvider.of<ProductDetailsCubit>(context);

  int quantity = 1;
  bool isFavorite;

  void increment() {
    quantity++;
    emit(ProductDetailsUpdate());
  }

  void decrement() {
    if (quantity > 1) {
      quantity--;
      emit(ProductDetailsUpdate());
    }
  }

  RepoHome repo = RepoHome();

  void addToFavorite({required int id}) async {
    var result = await repo.addToFavorite(id: id);

    result.fold(
          (error) {
        print(error);
      },
          (success) {
        isFavorite = true;
        emit(ProductDetailsUpdate());
      },
    );
  }
}