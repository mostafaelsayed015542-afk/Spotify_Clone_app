import 'package:dartz/dartz.dart';
import 'package:spotify/core/configs/usecase/usecase.dart';
import 'package:spotify/data/model/auth/auth_model.dart';
import 'package:spotify/domain/repo/auth/auth_repo.dart';
import 'package:spotify/service_locator.dart';

class SignUpUsecase implements Usecase<Either, AuthModel> {
  @override
  Future<Either> call({AuthModel? params}) async {
    return sl<AuthRepo>().SignUp(params!);
  }
}
