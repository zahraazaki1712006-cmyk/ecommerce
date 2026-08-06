import 'package:e_commerce/core/network/error_model.dart';
import 'package:e_commerce/features/auth/data/model/login_model.dart';

abstract class LoginState{}
class LoginInitState extends LoginState{}
class LoginLoadingState extends LoginState{}
class LoginSuccessState extends LoginState{
  User user;
  LoginSuccessState(this.user);
}
class LoginErrorState extends LoginState{
  ErrorModel errorModel;
  LoginErrorState(this.errorModel);
}
class LoginPasswordSecureChangeState extends LoginState{}



