import 'package:bloc_clean_architecture/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:bloc_clean_architecture/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:bloc_clean_architecture/features/auth/domain/usecases/user_sign_up.dart';
import 'package:bloc_clean_architecture/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:bloc_clean_architecture/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:bloc_clean_architecture/features/posts/presentation/bloc/posts/posts_bloc.dart';
import 'package:bloc_clean_architecture/features/posts/presentation/screens/home_screen.dart';
import 'package:bloc_clean_architecture/init_dependencies.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => serviceLocator<AuthBloc>()),
        BlocProvider(create: (context) => serviceLocator<PostsBloc>()),
      ],
      child: const MyApp(),
    ),
  );
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          title: 'Flutter Demo',
          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(brightness: Brightness.dark),
          home: child,
        );
      },
      child: SignUpScreen(),
    );
  }
}
