import 'package:e_commerce/features/auth/data/repo/auth_repo.dart';
import 'package:e_commerce/features/auth/presentation/auth_cubit/cubit_register/state_register.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterCubit extends Cubit<RegisterState>{
  RegisterCubit():super(RegisterInitState());
  static RegisterCubit get(context)=>BlocProvider.of(context);
  bool passwordSecure=false;
  void changePasswordSecureState(){
    passwordSecure=!passwordSecure;
    emit(RegisterChangePasswordSecureState());
  }
  var fallName=TextEditingController();
  var email=TextEditingController();
  var phone=TextEditingController();
  var password=TextEditingController();
  var passwordConfirm=TextEditingController();
  var formKey=GlobalKey<FormState>();
  AuthRepo repo=AuthRepo();
  void onRegisterPressed()async{
    if(formKey.currentState?.validate()==false)return;
    emit(RegisterLoadingState());
    var result=await repo.register(name: fallName.text, password: password.text, email: email.text, phone: phone.text);
    result.fold(
      (error)=>emit(RegisterErrorState(error)),
        (message)=>emit(RegisterSuccessState(message))

    );

  }


}
