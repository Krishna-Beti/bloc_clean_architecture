
import 'package:bloc_clean_architecture/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:bloc_clean_architecture/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:bloc_clean_architecture/features/auth/domain/repository/auth_repository.dart';
import 'package:bloc_clean_architecture/features/auth/domain/usecases/user_sign_in.dart';
import 'package:bloc_clean_architecture/features/auth/domain/usecases/user_sign_up.dart';
import 'package:bloc_clean_architecture/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:bloc_clean_architecture/features/posts/data/datasources/post_remote_data_source.dart';
import 'package:bloc_clean_architecture/features/posts/data/repositories/post_repository_impl.dart';
import 'package:bloc_clean_architecture/features/posts/domain/repository/post_repository.dart';
import 'package:bloc_clean_architecture/features/posts/domain/usecases/get_posts.dart';
import 'package:bloc_clean_architecture/features/posts/presentation/bloc/posts/posts_bloc.dart';
import 'package:get_it/get_it.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {

  _initAuth();
  _initPosts();
}

void _initAuth() {
  // data sources
  serviceLocator.registerFactory<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(),);

  // repositories
  serviceLocator.registerFactory<AuthRepository>(
        () => AuthRepositoryImpl(serviceLocator()),);

  // use cases
  serviceLocator.registerFactory(
        () => UserSignUp(serviceLocator()),);
  serviceLocator.registerFactory(
        () => UserSignIn(serviceLocator()),);

  // bloc
  serviceLocator.registerLazySingleton(
        () => AuthBloc(userSignUp: serviceLocator(), userSignIn: serviceLocator()),);
  
}

void _initPosts() {
  // datasources
  serviceLocator.registerFactory<PostRemoteDataSource>(
        () => PostRemoteDataSourceImpl(),);

  // repository
  serviceLocator.registerFactory<PostRepository>(
        () => PostRepositoryImpl(serviceLocator()),);

  // usecases
  serviceLocator.registerFactory(
        () => GetPosts(postRepository: serviceLocator()),);

  // bloc
  serviceLocator.registerLazySingleton(() => PostsBloc(getPosts: serviceLocator()),);
}