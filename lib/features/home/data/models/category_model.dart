class GetCategoriesResponse {
  bool? status;
  List<CategoriesModels>? categories;

  GetCategoriesResponse({this.status, this.categories});

  GetCategoriesResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'] ?? true;

    if (json['categories'] != null) {
      categories = [];
      json['categories'].forEach((categoryMap) {
        categories!.add(CategoriesModels.fromJson(categoryMap));
      });
    }
  }
}

class CategoriesModels {
  int? id;
  String? description;
  String? imagePath;
  List<Product>? products;
  String? title;

  CategoriesModels({
    this.id,
    this.description,
    this.imagePath,
    this.products,
    this.title,
  });

  CategoriesModels.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    description = json['description'];
    title = json['title'];
    imagePath = json['image_path'];

    if (json['products'] != null) {
      products = [];
      json['products'].forEach((productMap) {
        products!.add(Product.fromJson(productMap));
      });
    }
  }
}

class Product {
  int? id;
  String? name;
  String? description;
  double? price;
  double? rating;
  int? bestSeller;
  String? imagePath;
  bool? isFavorite;
  Category? category;

  Product({
    this.id,
    this.name,
    this.description,
    this.price,
    this.rating,
    this.bestSeller,
    this.imagePath,
    this.isFavorite,
    this.category,
  });

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];

    price = (json['price'] as num?)?.toDouble();
    rating = (json['rating'] as num?)?.toDouble();

    bestSeller = json['best_seller'];

    category = json['category'] != null
        ? Category.fromJson(json['category'])
        : null;

    imagePath = json['image_path'];
    isFavorite = json['is_favorite'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'rating': rating,
      'best_seller': bestSeller,
      'category': category?.toJson(),
      'image_path': imagePath,
      'is_favorite': isFavorite,
    };
  }
}

class Category {
  String? description;
  int? id;
  String? imagePath;
  String? title;

  Category({
    this.description,
    this.id,
    this.imagePath,
    this.title,
  });

  Category.fromJson(Map<String, dynamic> json) {
    description = json['description'];
    id = json['id'];
    imagePath = json['image_path'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    return {
      'description': description,
      'id': id,
      'image_path': imagePath,
      'title': title,
    };
  }
}