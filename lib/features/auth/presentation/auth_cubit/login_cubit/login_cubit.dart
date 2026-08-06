import 'package:e_commerce/features/auth/data/repo/auth_repo.dart';
import 'package:e_commerce/features/auth/presentation/auth_cubit/login_cubit/login_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class LoginCubit extends Cubit<LoginState> {
  LoginCubit() :super(LoginInitState());

  static LoginCubit get(context) => BlocProvider.of(context);
  bool passwordSecure = false;

  void changePasswordSecure() {
    passwordSecure = !passwordSecure;
    emit(LoginPasswordSecureChangeState());
  }

  var password = TextEditingController();
  var email = TextEditingController();
  var formKey = GlobalKey<FormState>();
  AuthRepo repo = AuthRepo();

  void onLoginPressed() async {
    if(formKey.currentState?.validate() == false) return;
    emit(LoginLoadingState());
    var result = await repo.login(email: email.text, password: password.text);
    result.fold(
            (error) => emit(LoginErrorState(error)),
            (user) => emit(LoginSuccessState(user))
    );
  }

}