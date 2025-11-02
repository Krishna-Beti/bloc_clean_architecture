
import 'package:bloc_clean_architecture/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:bloc_clean_architecture/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:bloc_clean_architecture/features/auth/domain/repository/auth_repository.dart';
import 'package:bloc_clean_architecture/features/auth/domain/usecases/user_sign_in.dart';
import 'package:bloc_clean_architecture/features/auth/domain/usecases/user_sign_up.dart';
import 'package:bloc_clean_architecture/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:get_it/get_it.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {

  _initAuth();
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