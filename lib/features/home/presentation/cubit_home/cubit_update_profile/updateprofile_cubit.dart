

import 'package:e_commerce/features/home/presentation/cubit_home/cubit_update_profile/updateprofile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repo.dart';

class UpdateProfileCubit extends Cubit<UpdateProfileState> {
  UpdateProfileCubit() : super(UpdateProfileInitial());

  static UpdateProfileCubit get(context) =>
      BlocProvider.of(context);

  RepoHome repo = RepoHome();

  Future<void> updateProfile({
    required String name,
    required String phone,
  }) async {
    emit(UpdateProfileLoading());

    var result = await repo.updateProfile(
      name: name,
      phone: phone,
    );

    result.fold(
          (error) => emit(UpdateProfileError(error)),
          (message) => emit(UpdateProfileSuccess(message)),
    );
  }
}