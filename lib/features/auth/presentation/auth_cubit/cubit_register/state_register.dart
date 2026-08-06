import 'package:e_commerce/core/network/error_model.dart';

abstract class RegisterState{}
class RegisterInitState extends RegisterState {}
class RegisterLoadingState extends RegisterState {}
class RegisterChangePasswordSecureState extends RegisterState {}
class RegisterSuccessState extends RegisterState {
  String message;
  RegisterSuccessState(this.message);
}
class RegisterErrorState extends RegisterState {
  ErrorModel errorModel;
  RegisterErrorState(this.errorModel);
}