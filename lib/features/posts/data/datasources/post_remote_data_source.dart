import 'package:bloc_clean_architecture/core/api_service/api_service.dart';
import 'package:bloc_clean_architecture/core/exceptions/custom_exception.dart';
import 'package:bloc_clean_architecture/features/posts/data/model/post_model.dart';
import 'package:dio/dio.dart';

abstract interface class PostRemoteDataSource {
  Future<PostModel> getPosts({required String skip});
}

class PostRemoteDataSourceImpl implements PostRemoteDataSource {

  @override
  Future<PostModel> getPosts({required String skip}) async {
    try {
      var response = await ApiService().networkService().getPostsApi(skip);
      return response;
    }
    on DioException catch (e) {
      final customException = e.error as CustomException;
      throw AppException(message: customException.message);
    } catch (e) {
      throw AppException(message: "Something went wrong");
    }
  }

}