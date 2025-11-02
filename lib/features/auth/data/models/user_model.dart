import 'package:bloc_clean_architecture/features/auth/domain/entities/user.dart';

class UserModel extends User {
  UserModel({
    required super.name,
    required super.email,
    required super.password,
    required super.id,
    required super.token,
    required super.error,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'],
      email: json['email'],
      password: json['password'],
      id: json['id'],
      token: json['token'],
      error: json['error'],
    );
  }

}
