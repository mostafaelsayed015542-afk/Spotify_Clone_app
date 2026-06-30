import 'package:dartz/dartz.dart';
import 'package:spotify/core/configs/usecase/usecase.dart';
import 'package:spotify/data/model/auth/user_model.dart';
import 'package:spotify/domain/repo/auth/auth_repo.dart';
import 'package:spotify/service_locator.dart';

class GetUserUsecase extends Usecase<Either, UserModel> {
  @override
  Future<Either> call({UserModel? params}) async {
    return await sl<AuthRepo>().getUser();
  }
}
