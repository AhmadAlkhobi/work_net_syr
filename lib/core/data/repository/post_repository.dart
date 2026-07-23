
import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/data/models/common_response.dart';
import 'package:e_commerce/core/data/models/post_model.dart';
import 'package:e_commerce/core/data/network/network_config.dart';
import 'package:e_commerce/core/enums/request_type.dart';
import 'package:e_commerce/core/utils/network_util.dart';

class PostRepository {

  Either<String, List<PostModel>> _parsePostListResponse(
      Map<String, dynamic> response) {
    try {

      if (response['statusCode'].toString().startsWith('2')) {

        final responseBody = response['response'];

        if (responseBody == null || responseBody['data'] == null) {
          return Right([]);
        }

        final dataField = responseBody['data'];

        List<dynamic> postListJson;

        if (dataField is Map &&
            dataField.containsKey('data') &&
            dataField['data'] is List) {
          postListJson = dataField['data'] as List<dynamic>;
        }

        else if (dataField is List) {
          postListJson = dataField;
        }

        else {
          postListJson = [];
        }

        List<PostModel> posts = postListJson
            .map((p) => PostModel.fromJson(p as Map<String, dynamic>))
            .toList();

        return Right(posts);
      } else {

        return Left(response['response']?['message'] ?? 'حدث خطأ غير متوقع');
      }
    } catch (e) {
      return Left("خطأ في تحليل البيانات: ${e.toString()}");
    }
  }

  Future<Either<String, List<PostModel>>> getAllPosts({int? page}) async {
    final response = await NetworkUtil.sendRequest(
      type: RequestType.GET,
      route: 'api/v1/posts',
      params: page != null ? {'page': page.toString()} : {},
      headers: NetworkConfig.getHeaders(type: RequestType.GET, needAuth: true),
    );
    return _parsePostListResponse(response);
  }

  Future<Either<String, List<PostModel>>> filterPosts(
      {required Map<String, dynamic> queryParams}) async {
    final response = await NetworkUtil.sendRequest(
      type: RequestType.GET,
      route: 'api/v1/posts/filter',
      params: queryParams,
      headers: NetworkConfig.getHeaders(type: RequestType.GET, needAuth: true),
    );
    return _parsePostListResponse(response);
  }

  Future<Either<String, List<PostModel>>> getMyPosts({int? page}) async {
    final response = await NetworkUtil.sendRequest(
      type: RequestType.GET,
      route: 'api/v1/posts/my-posts',
      params: page != null ? {'page': page.toString()} : {},
      headers: NetworkConfig.getHeaders(type: RequestType.GET, needAuth: true),
    );
    return _parsePostListResponse(response);
  }

  Future<Either<String, List<PostModel>>> getUserPosts({
    required int userId,
    int? page,
  }) async {
    final response = await NetworkUtil.sendRequest(
      type: RequestType.GET,
      route: 'api/v1/users/$userId/posts',
      params: page != null ? {'page': page.toString()} : {},
      headers: NetworkConfig.getHeaders(type: RequestType.GET, needAuth: true),
    );
    return _parsePostListResponse(response);
  }

  Future<Either<String, List<PostModel>>> getMyFavorites() async {
    final response = await NetworkUtil.sendRequest(
      type: RequestType.GET,
      route: 'api/v1/user/favorites',
      headers: NetworkConfig.getHeaders(type: RequestType.GET, needAuth: true),
    );
    return _parsePostListResponse(response);
  }

  Future<Either<String, PostModel>> createPost(
      {required Map<String, dynamic> body}) async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: 'api/v1/create-post',
        body: body,
        headers:
            NetworkConfig.getHeaders(type: RequestType.POST, needAuth: true),
      );
      CommonResponse<Map<String, dynamic>> commonResponse =
          CommonResponse.fromJson(response);
      if (commonResponse.getStatus) {
        return Right(PostModel.fromJson(commonResponse.data!));
      } else {
        return Left(commonResponse.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, PostModel>> updatePost(
      {required int postId, required Map<String, dynamic> body}) async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: 'api/v1/update-post/$postId',
        body: body,
        headers:
            NetworkConfig.getHeaders(type: RequestType.POST, needAuth: true),
      );
      CommonResponse<Map<String, dynamic>> commonResponse =
          CommonResponse.fromJson(response);
      if (commonResponse.getStatus) {
        return Right(PostModel.fromJson(commonResponse.data!));
      } else {
        return Left(commonResponse.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, String>> deletePost({required int postId}) async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.DELETE,
        route: 'api/v1/delete-post/$postId',
        headers:
            NetworkConfig.getHeaders(type: RequestType.DELETE, needAuth: true),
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

  Future<Either<String, String>> savePost({required int postId}) async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: 'api/v1/posts/$postId/save',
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

  Future<Either<String, String>> removeFavorite({required int postId}) async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.DELETE,
        route: 'api/v1/user/favorites/$postId',
        headers:
            NetworkConfig.getHeaders(type: RequestType.DELETE, needAuth: true),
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

  Future<Either<String, String>> applyForJob({
    required int postId,
    required String email,
    required String cvPath,
  }) async {
    try {
      final response = await NetworkUtil.sendMultipartRequest(
        route:
            'api/v1/posts/$postId/apply',
        type: RequestType.POST,
        fields: {'email': email},
        files: {'cv_path': cvPath},
        headers: NetworkConfig.getHeaders(
            type: RequestType.POST, needAuth: true, isMultipart: true),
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
}
