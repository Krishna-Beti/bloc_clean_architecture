import 'package:bloc_clean_architecture/core/error/failures.dart';
import 'package:bloc_clean_architecture/features/posts/domain/entities/post.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class PostRepository {

  Future<Either<Failure, PostEntity>> getPosts({
    required String skip
  });

}