import 'package:bloc_clean_architecture/core/constants/uri.dart';
import 'package:bloc_clean_architecture/features/auth/data/models/user_model.dart';
import 'package:bloc_clean_architecture/features/posts/data/model/post_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
part 'network_service.g.dart';

@RestApi(baseUrl: "")
abstract class NetworkService {
  factory NetworkService(
    Dio dio,
  ) = _NetworkService;

  @POST(registerUserUrl)
  Future<UserModel> registerUserApi(@Body() Map<String, dynamic> data);

  @POST(signInUserUrl)
  Future<UserModel> singInUserApi(@Body() Map<String, dynamic> data);

  @GET(getPostsUrl)
  Future<PostModel> getPostsApi(@Path() String skip);

}