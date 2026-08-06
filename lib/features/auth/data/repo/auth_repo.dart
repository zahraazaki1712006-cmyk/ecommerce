import 'package:dio/dio.dart';
import 'package:e_commerce/core/models/basic_mobels.dart';
import 'package:e_commerce/core/network/api_helper.dart';
import 'package:e_commerce/core/network/endpoints.dart';
import 'package:e_commerce/core/network/error_model.dart';
import 'package:dartz/dartz.dart';

import '../model/login_model.dart';

class AuthRepo{
  Future<Either<ErrorModel,User>> login({required String email,required String password}) async
  {
    try
    {
      var response =await ApiHelper.dio.post(EndPoints.login,
          data: FormData.fromMap({
            'email':email,
            'password':password
          }));
      var mapResponse=response.data as Map<String,dynamic>;
      LoginResponse loginResponse=LoginResponse.fronjson(mapResponse);
      accessToken=loginResponse.accessToken;
      refreshToken=loginResponse.accessRefresh;
      return right(loginResponse.user!);
    }
    catch(e)
    {
     return left( ErrorModel.detect(e));
    }
  }
  Future<Either<ErrorModel,String>> register({
  required String name,
    required String password,
    required String email,
    required String phone,
  }) async
  {
    try
    {
      var response =await ApiHelper.dio.post(EndPoints.register,
          data:FormData.fromMap({
            'name':name,
            'password':password,
            'email':email,
            'phone':phone,
            'image':await MultipartFile.fromFile("C:\\Users\\HP\\Pictures\\WhatsApp Image 2026-04-10 at 9.26.23 AM.jpeg")
          }));
       var mapResponse=response.data as Map<String,dynamic>;
       BasicResponse result=BasicResponse.fromJson(mapResponse);
       return right(result.message!);
    }
    catch(e)
    {
     return left(ErrorModel.detect(e));
    }
  }
}
