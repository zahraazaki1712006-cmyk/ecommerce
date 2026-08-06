import 'package:e_commerce/core/network/error_model.dart';
import '../../../data/models/category_model.dart';

abstract class FavoriteState{}
class FavoriteInitState extends FavoriteState{}
class FavoriteSuccessState extends FavoriteState
{
  List<Product> product;
  FavoriteSuccessState(this.product);
}
class FavoriteErrorState extends FavoriteState
{
  ErrorModel errorModel;
  FavoriteErrorState(this.errorModel);
}
class FavoriteLoadingState extends FavoriteState{}