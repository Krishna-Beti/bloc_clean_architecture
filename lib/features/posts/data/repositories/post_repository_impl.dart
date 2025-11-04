import 'package:bloc_clean_architecture/core/error/failures.dart';
import 'package:bloc_clean_architecture/core/exceptions/custom_exception.dart';
import 'package:bloc_clean_architecture/features/posts/data/datasources/post_remote_data_source.dart';
import 'package:bloc_clean_architecture/features/posts/domain/entities/post.dart';
import 'package:bloc_clean_architecture/features/posts/domain/repository/post_repository.dart';
import 'package:fpdart/fpdart.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource postRemoteDataSource;
  PostRepositoryImpl(this.postRemoteDataSource);

  @override
  Future<Either<Failure, PostEntity>> getPosts({required String skip}) async {
    try {
      var response = await postRemoteDataSource.getPosts(skip: skip);
      return right(response);
    }
    on AppException catch (e) {
      return left(Failure(e.message));
    }
  }

}