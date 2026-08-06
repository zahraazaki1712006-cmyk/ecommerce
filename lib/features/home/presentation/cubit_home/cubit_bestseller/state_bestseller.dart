import 'package:e_commerce/core/network/error_model.dart';
import 'package:e_commerce/features/home/data/models/category_model.dart';
import 'package:e_commerce/features/home/data/models/model_bestseller.dart';

abstract class BestSellerState{}
class BestSellerInitState extends BestSellerState{}
class BestSellerSuccessState extends BestSellerState
{
  List<Product> products;
  BestSellerSuccessState(this.products);
}
class BestSellerErrorState extends BestSellerState
{
  ErrorModel errorModel;
  BestSellerErrorState(this.errorModel);
}
class BestSellerLoadingState extends BestSellerState{}