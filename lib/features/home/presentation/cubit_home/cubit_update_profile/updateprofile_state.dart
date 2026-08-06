
import '../../../../../core/network/error_model.dart';

abstract class UpdateProfileState {}

class UpdateProfileInitial extends UpdateProfileState {}

class UpdateProfileLoading extends UpdateProfileState {}

class UpdateProfileSuccess extends UpdateProfileState {
  final String message;

  UpdateProfileSuccess(this.message);
}

class UpdateProfileError extends UpdateProfileState {
  final ErrorModel error;

  UpdateProfileError(this.error);
}