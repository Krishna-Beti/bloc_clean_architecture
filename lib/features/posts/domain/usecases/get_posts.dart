import 'package:bloc_clean_architecture/core/error/failures.dart';
import 'package:bloc_clean_architecture/core/usecase/usecase.dart';
import 'package:bloc_clean_architecture/features/posts/domain/entities/post.dart';
import 'package:bloc_clean_architecture/features/posts/domain/repository/post_repository.dart';
import 'package:fpdart/src/either.dart';

class GetPosts implements UseCase< PostEntity, String> {
  final PostRepository postRepository;
  GetPosts({required this.postRepository});

  @override
  Future<Either<Failure, PostEntity>> call(String params) async {
    return await postRepository.getPosts(skip: params);
  }

}