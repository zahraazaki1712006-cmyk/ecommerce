import 'package:e_commerce/features/home/data/repo.dart';
import 'package:e_commerce/features/home/presentation/cubit_home/cubit_recommed/recommend_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RecommendCubit extends Cubit<RecommendState>{
  RecommendCubit():super(RecommendInitState());
  static RecommendCubit get(context)=>BlocProvider.of(context);
  RepoHome repo=RepoHome();
 RecommendProducts() async {
    emit(RecommendLoadingState());
    var result=await repo.topRatedProducts();
    result.fold(
            (error)=>emit(RecommendErrorState(error)),
            (product)=>emit(RecommendSuccessState(product))
    );
  }
}