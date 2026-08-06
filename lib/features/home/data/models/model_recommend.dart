import 'category_model.dart';

class ResponeRecommend {
  List<Product>? products;
  bool? status;

  ResponeRecommend({this.products, this.status});

  ResponeRecommend.fromJson(Map<String, dynamic> json) {
    if (json['products'] != null) {
      products = <Product>[];
      json['products'].forEach((v) {
        products!.add(Product.fromJson(v));
      });
    }
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    return {
      'products': products?.map((v) => v.toJson()).toList(),
      'status': status,
    };
  }
}
