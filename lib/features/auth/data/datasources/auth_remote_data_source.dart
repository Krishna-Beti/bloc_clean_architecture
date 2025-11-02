import 'package:bloc_clean_architecture/core/api_service/api_service.dart';
import 'package:bloc_clean_architecture/core/exceptions/custom_exception.dart';
import 'package:bloc_clean_architecture/features/auth/data/models/user_model.dart';
import 'package:dio/dio.dart';

abstract interface class AuthRemoteDataSource {
  Future<UserModel> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  });

  Future<UserModel> signInWithEmailPassword({
    required String email,
    required String password,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<UserModel> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      Map<String, dynamic> data = {
        "email": email,
        "password": password,
      };
      var response = ApiService().networkService().singInUserApi(data);
      return response;
    } on DioException catch (e) {
      print("Came in DioException ---------------------------------");
      final customException = e.error as CustomException;
      print("================== ${customException.message}");
      throw AppException(message: customException.message);
    } catch (e) {
      print("====================== Came In Catch ======= $e");
      throw AppException(message: "Something went wrong");
    }
  }

  @override
  Future<UserModel> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      Map<String, dynamic> data = {
        "username": name,
        "email": email,
        "password": password,
      };
      var response = await ApiService().networkService().registerUserApi(data);
      return response;
    } on DioException catch (e) {
      final customException = e.error as CustomException;
      print("================== ${customException.message}");
      throw AppException(message: customException.message);
    } catch (e) {
      throw AppException(message: "Something went wrong");
    }
  }
}
