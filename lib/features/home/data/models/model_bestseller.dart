import 'package:e_commerce/features/home/data/models/category_model.dart';

class ResponeBestSeller {
  List<Product>? bestSellerProducts;
  bool? status;

  ResponeBestSeller({this.bestSellerProducts, this.status});

  ResponeBestSeller.fromJson(Map<String, dynamic> json) {
    if (json['best_seller_products'] != null) {
      bestSellerProducts = <Product>[];
      json['best_seller_products'].forEach((v) {
        bestSellerProducts!.add(Product.fromJson(v));
      });
    }
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    return {
      'best_seller_products':
      bestSellerProducts?.map((v) => v.toJson()).toList(),
      'status': status,
    };
  }
}