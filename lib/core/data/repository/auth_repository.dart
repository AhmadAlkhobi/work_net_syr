import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/data/models/common_response.dart';
import 'package:e_commerce/core/data/models/login_response_model.dart';
import 'package:e_commerce/core/data/models/register_response_model.dart';
import 'package:e_commerce/core/data/network/network_config.dart';
import 'package:e_commerce/core/enums/request_type.dart';
import 'package:e_commerce/core/utils/network_util.dart';

class AuthRepository {

  Future<Either<String, RegisterResponseModel>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: 'api/v1/register',
        body: {
          "name": name,
          "email": email,
          "password": password,
        },
        headers: NetworkConfig.getHeaders(type: RequestType.POST),
      );
      print("Server Response for Register: $response");

      CommonResponse<Map<String, dynamic>> commonResponse =
          CommonResponse.fromJson(response);

      if (commonResponse.getStatus) {

        return Right(RegisterResponseModel.fromJson(commonResponse.data!));
      } else {
        return Left(commonResponse.message);
      }
    } catch (e) {
      return Left("حدث خطأ غير متوقع: ${e.toString()}");
    }
  }

  Future<Either<String, LoginResponseModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: 'api/v1/login',
        body: {
          "email": email,
          "password": password,
        },
        headers: NetworkConfig.getHeaders(type: RequestType.POST),
      );

      CommonResponse<Map<String, dynamic>> commonResponse =
          CommonResponse.fromJson(response);

      if (commonResponse.getStatus) {

        return Right(LoginResponseModel.fromJson(commonResponse.data!));
      } else {
        return Left(commonResponse.message);
      }
    } catch (e) {
      return Left("حدث خطأ غير متوقع: ${e.toString()}");
    }
  }

  Future<Either<String, LoginResponseModel>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: 'api/v1/verifyRegister-otp',
        body: {
          "email": email,
          "otp": otp,
        },
        headers: NetworkConfig.getHeaders(type: RequestType.POST),
      );

      CommonResponse<Map<String, dynamic>> commonResponse =
          CommonResponse.fromJson(response);

      if (commonResponse.getStatus) {

        return Right(LoginResponseModel.fromJson(commonResponse.data!));
      } else {
        return Left(commonResponse.message);
      }
    } catch (e) {
      return Left("حدث خطأ غير متوقع: ${e.toString()}");
    }
  }

  Future<Either<String, String>> changePassword({
    required String oldPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  }) async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: 'api/v1/user/update-password',
        body: {
          "current_password": oldPassword,
          "new_password": newPassword,
          "new_password_confirmation": newPasswordConfirmation,
        },
        headers:
            NetworkConfig.getHeaders(type: RequestType.POST, needAuth: true),
      );

      CommonResponse<dynamic> commonResponse =
          CommonResponse.fromJson(response);

      return commonResponse.getStatus
          ? Right(commonResponse.message)
          : Left(commonResponse.message);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, String>> forgotPassword({
    required String email,
  }) async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: 'api/v1/forgot-password',
        body: {"email": email},
        headers: NetworkConfig.getHeaders(type: RequestType.POST),
      );
      CommonResponse<dynamic> commonResponse =
          CommonResponse.fromJson(response);
      return commonResponse.getStatus
          ? Right(commonResponse.message)
          : Left(commonResponse.message);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, String>> verifyPasswordResetOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: 'api/v1/verify-otp',
        body: {"email": email, "otp": otp},
        headers: NetworkConfig.getHeaders(type: RequestType.POST),
      );
      CommonResponse<dynamic> commonResponse =
          CommonResponse.fromJson(response);
      return commonResponse.getStatus
          ? Right(commonResponse.message)
          : Left(commonResponse.message);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, LoginResponseModel>> resetPassword({
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: 'api/v1/resetPassword',
        body: {
          "email": email,
          "password": password,
          "password_confirmation": passwordConfirmation
        },
        headers: NetworkConfig.getHeaders(type: RequestType.POST),
      );
      CommonResponse<Map<String, dynamic>> commonResponse =
          CommonResponse.fromJson(response);
      if (commonResponse.getStatus) {
        return Right(LoginResponseModel.fromJson(commonResponse.data!));
      } else {
        return Left(commonResponse.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }
}
