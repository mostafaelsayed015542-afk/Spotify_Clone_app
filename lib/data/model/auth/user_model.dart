import 'package:spotify/domain/entities/auth/get_user.dart';

class UserModel {
  String? fullName;
  String? email;
  String? image;

  UserModel({this.fullName, this.email, this.image});
  factory UserModel.fromjson(Map<String, dynamic> json) {
    return UserModel(fullName: json['name'], email: json['email']);
  }
}

extension UserModelToEntity on UserModel {
  GetUserEntity toEntity() {
    return GetUserEntity(name: fullName, email: email, image: image);
  }
}
