import 'package:e_commerce/core/network/error_model.dart';
import '../../../data/models/category_model.dart';

abstract class RecommendState{}
class RecommendInitState extends RecommendState{}
class RecommendSuccessState extends RecommendState
{
  List<Product> product;
  RecommendSuccessState(this.product);
}
class RecommendErrorState extends RecommendState
{
  ErrorModel errorModel;
  RecommendErrorState(this.errorModel);
}
class RecommendLoadingState extends RecommendState{}