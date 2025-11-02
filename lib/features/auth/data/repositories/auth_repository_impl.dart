
import 'package:bloc_clean_architecture/core/error/failures.dart';
import 'package:bloc_clean_architecture/core/exceptions/custom_exception.dart';
import 'package:bloc_clean_architecture/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:bloc_clean_architecture/features/auth/domain/entities/user.dart';
import 'package:bloc_clean_architecture/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class AuthRepositoryImpl implements AuthRepository {

  final AuthRemoteDataSource authRemoteDataSource;
  AuthRepositoryImpl(this.authRemoteDataSource);

  @override
  Future<Either<Failure, User>> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      var response = await authRemoteDataSource.signInWithEmailPassword(
          email: email,
          password: password
      );
      return right(response);
    }
    on AppException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, User>> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      var response = await authRemoteDataSource.signUpWithEmailPassword(name: name, email: email, password: password);
      return right(response);
    }
    on AppException catch (e) {
      return left(Failure(e.message));
    }
  }
}
