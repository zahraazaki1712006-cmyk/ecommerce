import 'package:e_commerce/features/home/presentation/cubit_home/cubit_search/search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repo.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());
   static SearchCubit get(context)=>BlocProvider.of(context);
  RepoHome repo = RepoHome();

  void search(String text) async {
    emit(SearchLoading());

    var result = await repo.searchProducts(text: text);

    result.fold(
          (error) => emit(SearchError(error)),
          (products) => emit(SearchSuccess(products)),
    );
  }
}