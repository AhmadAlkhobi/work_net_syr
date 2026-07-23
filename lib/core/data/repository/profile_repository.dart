
import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/data/models/common_response.dart';
import 'package:e_commerce/core/data/models/profile_model.dart';
import 'package:e_commerce/core/data/network/network_config.dart';
import 'package:e_commerce/core/enums/request_type.dart';
import 'package:e_commerce/core/utils/network_util.dart';

class ProfileRepository {

  Either<String, List<ProfileModel>> _parseProfileListResponse(
      Map<String, dynamic> response) {
    try {
      if (response['statusCode'].toString().startsWith('2')) {
        final responseBody = response['response'];
        if (responseBody == null || responseBody['data'] == null) {
          return const Right([]);
        }

        final dataField = responseBody['data'];
        List<dynamic> profileListJson;

        if (dataField is Map &&
            dataField.containsKey('data') &&
            dataField['data'] is List) {
          profileListJson = dataField['data'] as List<dynamic>;
        } else if (dataField is List) {
          profileListJson = dataField;
        } else {
          profileListJson = [];
        }

        List<ProfileModel> profiles = profileListJson
            .map((p) => ProfileModel.fromJson(p as Map<String, dynamic>))
            .toList();

        return Right(profiles);
      } else {
        return Left(response['response']?['message'] ?? 'حدث خطأ غير متوقع');
      }
    } catch (e) {
      return Left("خطأ في تحليل البيانات: ${e.toString()}");
    }
  }

  Future<Either<String, ProfileModel>> getMyProfile() async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.GET,
        route: 'api/v1/profile',
        headers:
            NetworkConfig.getHeaders(type: RequestType.GET, needAuth: true),
      );
      CommonResponse<Map<String, dynamic>> commonResponse =
          CommonResponse.fromJson(response);
      if (commonResponse.getStatus) {
        return Right(ProfileModel.fromJson(commonResponse.data!));
      } else {
        return Left(commonResponse.statusCode == 404
            ? 'not_found'
            : commonResponse.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, ProfileModel>> getUserProfile(
      {required int userId}) async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.GET,
        route: 'api/v1/profile/$userId',
        headers:
            NetworkConfig.getHeaders(type: RequestType.GET, needAuth: true),
      );
      CommonResponse<Map<String, dynamic>> commonResponse =
          CommonResponse.fromJson(response);
      if (commonResponse.getStatus) {
        return Right(ProfileModel.fromJson(commonResponse.data!));
      } else {
        return Left(commonResponse.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, ProfileModel>> updateCreateProfile({
    required Map<String, String> fields,
    Map<String, String>? files,
    required bool isUpdate,
  }) async {
    try {
      final response = await NetworkUtil.sendMultipartRequest(
        route: isUpdate ? 'api/v1/updateProfile' : 'api/v1/profile',
        type: RequestType.POST,
        fields: fields,
        files: files ?? {},
        headers: NetworkConfig.getHeaders(
            type: RequestType.POST, needAuth: true, isMultipart: true),
      );
      CommonResponse<Map<String, dynamic>> commonResponse =
          CommonResponse.fromJson(response);
      if (commonResponse.getStatus) {
        return Right(ProfileModel.fromJson(commonResponse.data!));
      } else {
        return Left(commonResponse.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<ProfileModel>>> filterUsers({
    required Map<String, dynamic> queryParams,
  }) async {
    final response = await NetworkUtil.sendRequest(
      type: RequestType.GET,
      route: 'api/v1/users/filter',
      params: queryParams,
      headers: NetworkConfig.getHeaders(type: RequestType.GET, needAuth: true),
    );

    return _parseProfileListResponse(response);
  }
}
