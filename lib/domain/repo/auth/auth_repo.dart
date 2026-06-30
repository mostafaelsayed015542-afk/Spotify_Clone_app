import 'package:dartz/dartz.dart';
import 'package:spotify/data/model/auth/auth_model.dart';
import 'package:spotify/data/model/auth/auth_signin_model.dart';

abstract class AuthRepo {
  Future<Either> SignUp(AuthModel auth);
  Future<Either> SignIn(AuthSigninModel auth);
  Future<void> signOut();
  Future<Either> getUser();
}
