import 'package:e_commerce/core/data/models/user_model.dart';

class RegisterResponseModel {
  final UserModel user;

  RegisterResponseModel({required this.user});

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) {
    return RegisterResponseModel(
      user: UserModel.fromJson(json['user']),
    );
  }
}
