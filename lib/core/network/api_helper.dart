import 'package:dio/dio.dart';
import 'package:e_commerce/core/network/endpoints.dart';
String? accessToken;
String? refreshToken;
class ApiHelper{
  static Dio dio=Dio(BaseOptions(baseUrl: EndPoints.baseUrl));
}
