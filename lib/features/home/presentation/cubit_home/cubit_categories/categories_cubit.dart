import 'package:e_commerce/features/home/data/repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'categories_states.dart';

class GetCategoryCubit extends Cubit<GetCategoryState> {
  GetCategoryCubit(): super(GetCategoryInitial());
  static GetCategoryCubit get(context)=>BlocProvider.of(context);
  int selectedCategoryId = -1;
   RepoHome homeRepo=RepoHome();
  Future<void> getCategory() async {
    emit(GetCategoryLoading());
    var categories = await homeRepo.getCategories();
    categories.fold(
          (error) {
        emit(GetCategoryError(error: error));
      },
          (categores){
            if (categores.isNotEmpty) {
              selectedCategoryId = categores.first.id ?? -1;
            }
            emit(GetCategorySuccess(categories: categores));}
    );
  }

  void selectCategory(int id) {
    selectedCategoryId = id;
    if (state is GetCategorySuccess) {
      emit(GetCategorySuccess(categories: (state as GetCategorySuccess).categories));
    }
  }

}