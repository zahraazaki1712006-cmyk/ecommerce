import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/category_model.dart';
import 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit() : super(FavoriteInitState());

  List<Product> favoriteProducts = [];

  void getFavoriteProducts(List<Product> allProducts) {

    emit(FavoriteLoadingState());

    favoriteProducts = allProducts
        .where((product) => product.isFavorite == true)
        .toList();

    emit(FavoriteSuccessState(favoriteProducts));
  }
}