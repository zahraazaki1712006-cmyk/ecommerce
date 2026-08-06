

import '../../../../../core/network/error_model.dart';
import '../../../../auth/data/model/login_model.dart';

abstract class ProfileState {}

class ProfileInitState extends ProfileState {}

class ProfileLoadingState extends ProfileState {}

class ProfileSuccessState extends ProfileState {
  User user;

  ProfileSuccessState(this.user);
}

class ProfileErrorState extends ProfileState {
  ErrorModel error;

  ProfileErrorState(this.error);
}