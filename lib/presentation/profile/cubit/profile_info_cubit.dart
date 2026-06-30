import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:spotify/domain/entities/auth/get_user.dart';
import 'package:spotify/domain/usecase/get_user_usecase.dart';
import 'package:spotify/service_locator.dart';

part 'profile_info_state.dart';

class ProfileInfoCubit extends Cubit<ProfileInfoState> {
  ProfileInfoCubit() : super(ProfileInfoInitial());
  getUser() async {
    emit(ProfileInfoLoading());
    var user = await sl<GetUserUsecase>().call();
    user.fold(
      (l) {
        emit(ProfileInfoFailure(error: l.toString()));
      },
      (r) {
        emit(ProfileInfoSuccess(getUserEntity: r));
      },
    );
  }
}
