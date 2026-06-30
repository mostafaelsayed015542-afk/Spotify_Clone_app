import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:spotify/data/model/auth/auth_model.dart';
import 'package:spotify/data/model/auth/auth_signin_model.dart';
import 'package:spotify/data/model/auth/user_model.dart';
import 'package:spotify/domain/entities/auth/get_user.dart';

abstract class AuthFirebaseService {
  Future<Either> SignIn(AuthSigninModel auth);
  Future<Either> SignUp(AuthModel auth);
  Future<void> signOut();
  Future<Either> getUser();
}

class AuthFirebaseServiceImpl extends AuthFirebaseService {
  @override
  Future<Either> SignIn(AuthSigninModel auth) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: auth.email,
        password: auth.password,
      );
      return right("sign in successfully");
    } on Exception catch (e) {
      String massage = '';
      if (e is FirebaseAuthException) {
        switch (e.code) {
          case 'invalid-credential':
            massage = "you cant sign in with this email and password";
            break;

          case 'invalid-email':
            massage = "Please enter a valid email";
            break;
          case 'invalid-login-credentials':
            massage = "please enter a valid password";
            break;
          default:
            massage = "An unknown error occurred";
        }
      } else {
        massage = "An unknown error occurred";
      }
      return left(massage);
    }
  }

  @override
  Future<Either> SignUp(AuthModel auth) async {
    try {
      var data = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: auth.email,
        password: auth.password,
      );

      FirebaseFirestore.instance.collection('Users').doc(data.user?.uid).set({
        'name': auth.fullname,
        'email': data.user?.email,
      });
      return right("sign up successfully");
    } on Exception catch (e) {
      String massage = '';
      if (e is FirebaseAuthException) {
        switch (e.code) {
          case 'weak-password':
            massage = "The password provided is too weak";
            break;
          case 'email-already-in-use':
            massage = "The account already exists for that email";
            break;
          case 'user-not-found':
            massage = "No user found for that email";
            break;
          case 'wrong-password':
            massage = "Wrong password provided for that user";
            break;
          default:
            massage = "An unknown error occurred";
        }
      } else {
        massage = "An unknown error occurred";
      }
      return left(massage);
    }
  }

  @override
  Future<void> signOut() {
    return FirebaseAuth.instance.signOut();
  }

  @override
  Future<Either> getUser() async {
    FirebaseAuth firebaseAuth = FirebaseAuth.instance;
    FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
    try {
      var user = await firebaseFirestore
          .collection('Users')
          .doc(firebaseAuth.currentUser?.uid)
          .get();
      UserModel userModel = UserModel.fromjson(user.data()!);
      userModel.image =
          firebaseAuth.currentUser?.photoURL ?? 'assets/images/person.jpg';
      GetUserEntity userEntity = userModel.toEntity();
      return right(userEntity);
    } on Exception catch (_) {
      return left("An unknown error occurred");
    }
  }
}
