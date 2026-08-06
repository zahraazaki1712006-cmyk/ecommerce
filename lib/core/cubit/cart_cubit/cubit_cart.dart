import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:e_commerce/features/home/data/models/category_model.dart';
import 'package:e_commerce/core/models/card_item.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  static CartCubit get(context) => BlocProvider.of(context);

  List<CartItem> cart = [];

  void addCart(Product product, int quantity) {
    cart.add(
      CartItem(product, quantity),
    );
    emit(CartUpdated());
  }

  void removeCart(Product product) {
    cart.removeWhere((item) => item.product.id == product.id,);
    emit(CartUpdated());
  }

  void increment(CartItem item) {
    item.quantity++;
    emit(CartUpdated());
  }

  void decrement(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    }

    emit(CartUpdated());
  }
  double subtotal() {
    return cart.fold(
      0,
          (sum, item) => sum + ((item.product.price ?? 0) * item.quantity),
    );
  }

  double tax() {
    return 5;
  }

  double delivery() {
    return 10;
  }

  double total() {
    return subtotal() + tax() + delivery();
  }
}