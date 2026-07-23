

import 'package:e_commerce/core/data/models/token_info.dart';
import 'package:e_commerce/core/data/models/user_model.dart';

class LoginResponseModel {
  final UserModel? user;
  final AuthorisationModel authorisation;

  LoginResponseModel({
    this.user,
    required this.authorisation,
  });

  TokenInfo get toTokenInfo => TokenInfo(token: authorisation.token);

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(

      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,

      authorisation: AuthorisationModel.fromJson(json['authorisation']),
    );
  }
}

class AuthorisationModel {
  final String token;
  final String type;

  AuthorisationModel({
    required this.token,
    required this.type,
  });

  factory AuthorisationModel.fromJson(Map<String, dynamic> json) {
    return AuthorisationModel(
      token: json['token'],
      type: json['type'],
    );
  }
}
