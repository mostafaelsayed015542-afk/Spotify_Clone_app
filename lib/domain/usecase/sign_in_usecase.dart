import 'package:dartz/dartz.dart';
import 'package:spotify/core/configs/usecase/usecase.dart';
import 'package:spotify/data/model/auth/auth_signin_model.dart';
import 'package:spotify/domain/repo/auth/auth_repo.dart';
import 'package:spotify/service_locator.dart';

class SignInUsecase implements Usecase<Either, AuthSigninModel> {
  @override
  Future<Either> call({AuthSigninModel? params}) {
    return sl<AuthRepo>().SignIn(params!);
  }
}
