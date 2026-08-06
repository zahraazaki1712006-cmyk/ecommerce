import 'package:e_commerce/features/home/data/repo.dart';
import 'package:e_commerce/features/home/presentation/cubit_home/cubit_bestseller/state_bestseller.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BestSellerCubit extends Cubit<BestSellerState>{
  BestSellerCubit():super(BestSellerInitState());
  static BestSellerCubit get(context)=>BlocProvider.of(context);
  RepoHome repo=RepoHome();
  bestSellerProduct() async {
    emit(BestSellerLoadingState());
    var result=await repo.bestSellerProducts();
    result.fold(
      (error)=>emit(BestSellerErrorState(error)),
        (products)=>emit(BestSellerSuccessState(products))
    );
  }
}