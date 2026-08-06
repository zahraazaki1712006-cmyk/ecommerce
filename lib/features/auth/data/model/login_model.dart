import 'package:dio/dio.dart';
class LoginResponse{
  String? accessToken;
  String? accessRefresh;
  bool?status;
  User ?user;
  LoginResponse({this.accessRefresh,this.accessToken,this.status,this.user});
  LoginResponse.fronjson(Map<String,dynamic>json){
    accessToken=json['access_token'];
    accessRefresh=json['refresh_token'];
    status=json['status'];
    if(json['user']!=null){
      user=User.fromjson(json);
    }
  }
}
class User {
  String? email;
  List<dynamic>? favoriteProducts;
  int? id;
  String?imagePath;
  String ?name;
  String?phone;

  User({this.email,this.favoriteProducts,this.id,this.imagePath,this.name,this.phone});
  User.fromjson(Map<String,dynamic>json){
    email=json['email'];
    favoriteProducts=json['favorite_products'];
    id=json['id'];
    imagePath=json['image_path'];
    name=json['name'];
    phone=json['phone'];
  }
}
