import 'package:equatable/equatable.dart';
import 'package:imp_test/domain/model/user_entity.dart';

class UserModel extends UserEntity with EquatableMixin {
  const UserModel({
    super.accessToken,
    super.refreshToken,
    super.id,
    super.username,
    super.email,
    super.firstName,
    super.lastName,
    super.gender,
    super.image,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    accessToken: json['accessToken'],
    refreshToken: json['refreshToken'],
    id: json['id'],
    username: json['username'],
    email: json['email'],
    firstName: json['firstName'],
    lastName: json['lastName'],
    gender: json['gender'],
    image: json['image'],
  );
  Map<String, dynamic> toJson() => {
    'accessToken': accessToken,
    'refreshToken': refreshToken,
    'id': id,
    'username': username,
    'email': email,
    'firstName': firstName,
    'lastName': lastName,
    'gender': gender,
    'image': image,
  };
}
