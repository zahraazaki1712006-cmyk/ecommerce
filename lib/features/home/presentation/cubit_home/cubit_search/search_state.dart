import '../../../../../core/network/error_model.dart';
import '../../../data/models/category_model.dart';

abstract class SearchState {}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchSuccess extends SearchState {
  final List<Product> products;

  SearchSuccess(this.products);
}

class SearchError extends SearchState {
  final ErrorModel error;

  SearchError(this.error);
}