
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repo.dart';
import 'get_user_data_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitState());

  static ProfileCubit get(context) =>
      BlocProvider.of(context);

  RepoHome repo = RepoHome();

  getUserData() async {
    emit(ProfileLoadingState());

    var result = await repo.getUserData();

    result.fold(
          (error) {
        emit(ProfileErrorState(error));
      },
          (user) {
        emit(ProfileSuccessState(user));
      },
    );
  }
}