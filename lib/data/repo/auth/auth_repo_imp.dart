import 'package:dartz/dartz.dart';
import 'package:spotify/data/model/auth/auth_model.dart';
import 'package:spotify/data/model/auth/auth_signin_model.dart';
import 'package:spotify/data/source/auth/firebase_service.dart';
import 'package:spotify/domain/repo/auth/auth_repo.dart';
import 'package:spotify/service_locator.dart';

class AuthRepoImp extends AuthRepo {
  @override
  Future<Either> SignIn(AuthSigninModel auth) async {
    return await sl<AuthFirebaseService>().SignIn(auth);
  }

  @override
  Future<Either> SignUp(AuthModel auth) async {
    return await sl<AuthFirebaseService>().SignUp(auth);
  }

  @override
  Future<void> signOut() async {
    return await sl<AuthFirebaseService>().signOut();
  }

  @override
  Future<Either> getUser() async {
    return await sl<AuthFirebaseService>().getUser();
  }
}
