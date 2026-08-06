
import '../../../auth/data/model/login_model.dart';

class GetUserDataResponse{
  bool? status;
  User? user;
  GetUserDataResponse({this.status,this.user});
  GetUserDataResponse.fromJson(Map<String,dynamic>json){
    status=json['status'];
    if(json['user']!=null){
      user=User.fromjson(json['user']);
    }
  }
}