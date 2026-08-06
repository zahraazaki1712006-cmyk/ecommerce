

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:e_commerce/core/models/basic_mobels.dart';

import '../../../core/network/api_helper.dart';
import '../../../core/network/endpoints.dart';
import '../../../core/network/error_model.dart';
import '../../auth/data/model/login_model.dart';
import 'models/category_model.dart';
import 'models/get_user_data_model.dart';
import 'models/model_bestseller.dart';
import 'models/model_recommend.dart';

class RepoHome{
  Future <Either<ErrorModel,List<CategoriesModels>>>getCategories()async
  {
    try
    {
      var response =await ApiHelper.dio.get(EndPoints.categories,options: Options(headers: {'Authorization':'Bearer $accessToken'}));
      print(' Response Data: ${response.data}');
      // var json=response.data as Map<String,dynamic>;
      // GetCategoriesResponse result=GetCategoriesResponse.fromJson(json);
      // return right(result.categories??[]);
      GetCategoriesResponse result = GetCategoriesResponse.fromJson(response.data);

      return right(result.categories ?? []);
    }
    catch(e)
    {
      print(' Error in getCategories: $e');
      return left(ErrorModel.detect(e));
    }
  }
  Future<Either<ErrorModel,List<Product>>>bestSellerProducts() async
  {
    try
    {
      var response =await ApiHelper.dio.get(EndPoints.bestSeller,options: Options(headers: {'Authorization':'Bearer $accessToken'}));
      var json=response.data as Map<String,dynamic>;
      ResponeBestSeller result=ResponeBestSeller.fromJson(json);
      return right(result.bestSellerProducts??[]);
    }
    catch(e)
    {
      return left(ErrorModel.detect(e));
    }
  }

  Future<Either<ErrorModel,List<Product>>>topRatedProducts() async
  {
    try
    {
      print('Token = $accessToken');
      var response =await ApiHelper.dio.get(EndPoints.recommendProducts,options: Options(headers: {'Authorization':'Bearer $accessToken'}));
      var json=response.data as Map<String,dynamic>;
      ResponeRecommend result=ResponeRecommend.fromJson(json);
      return right(result.products??[]);
    }
    catch(e)
    {
      return left(ErrorModel.detect(e));
    }
  }
  Future<Either<ErrorModel, List<Product>>> getProductsFromCategories({
    required int id,
  }) async {
    try {
      var data = await ApiHelper.dio.get(
      EndPoints.categories,
       options:Options( headers: {'Authorization': 'Bearer $accessToken'},)
      );
      print('token: $accessToken');
      Map<String, dynamic> json = data.data;
      List<Product> products = [];

      for (var item in json['categories']) {
        if (id == item['id']) {
          for (var product in item['products']) {
            products.add(Product.fromJson(product));
          }
          break;
        }
      }
      return Right(products);
    } catch (e) {
     return left(ErrorModel.detect(e));
    }
  }
  Future<Either<ErrorModel,String>> addToFavorite({required int id }) async
  {
    try
    {
      var response =await ApiHelper.dio.post(EndPoints.addToFavorite,options: Options(headers: {'Authorization':'Bearer $accessToken'}),data:FormData.fromMap({'product_id':id}));
      var json=response.data as Map<String,dynamic>;
      BasicResponse result=BasicResponse.fromJson(json);
      return right(result.message!);

    }
    catch(e)
    {
      return left(ErrorModel.detect(e));
    }
  }
  Future<Either<ErrorModel, List<Product>>> searchProducts({
    required String text,
  }) async {
    try {
      var response = await ApiHelper.dio.get(
        EndPoints.search,
        options: Options(
          headers: {
            'Authorization': 'Bearer $accessToken',
          },
        ),
        queryParameters: {
          'q': text,
        },
      );

      var json = response.data as Map<String, dynamic>;

      List<Product> products = [];

      for (var item in json['products']) {
        products.add(Product.fromJson(item));
      }

      return right(products);
    } catch (e) {
      return left(ErrorModel.detect(e));
    }
  }
  Future<Either<ErrorModel, String>> updateProfile({
    required String name,
    required String phone,
  }) async {
    try {
      var response = await ApiHelper.dio.put(
        EndPoints.updateProfile,
        options: Options(
          headers: {
            'Authorization': 'Bearer $accessToken',
          },
        ),
        data: FormData.fromMap({
          'name': name,
          'phone': phone,
          'image':  await MultipartFile.fromFile(
            "C:\\Users\\HP\\Pictures\\girl.jpg",
          ),
        }),
      );

      BasicResponse result = BasicResponse.fromJson(response.data);

      return right(result.message!);
    } catch (e) {
      return left(ErrorModel.detect(e));
    }
  }
  Future<Either<ErrorModel, User>> getUserData() async {
    try {
      var response = await ApiHelper.dio.get(
        EndPoints.getUserData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $accessToken',
          },
        ),
      );

      GetUserDataResponse result =
      GetUserDataResponse.fromJson(response.data);

      return right(result.user!);
    } catch (e) {
      return left(ErrorModel.detect(e));
    }
  }


}