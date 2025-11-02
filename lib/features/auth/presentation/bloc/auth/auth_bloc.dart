import 'package:bloc/bloc.dart';
import 'package:bloc_clean_architecture/features/auth/domain/entities/user.dart';
import 'package:bloc_clean_architecture/features/auth/domain/usecases/user_sign_in.dart';
import 'package:bloc_clean_architecture/features/auth/domain/usecases/user_sign_up.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';

part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final UserSignUp _userSignUp;
  final UserSignIn _userSignIn;

  AuthBloc({required UserSignUp userSignUp, required UserSignIn userSignIn})
    : _userSignUp = userSignUp, _userSignIn = userSignIn,
      super(AuthInitial()) {
    on<AuthSignUp>((event, emit) async {
      emit(AuthLoading());
      final  res = await _userSignUp(SignUpParams(name: event.name, email: event.email, password: event.password));
      res.fold((l) => emit(AuthFailure(l.message)), (r) => emit(AuthSuccess(r)),);
    },);
    on<AuthSignIn>((event, emit) async {
      print("============= On Sign In Came");
      emit(AuthLoading());
      final  res = await _userSignIn(SignInParams(email: event.email, password: event.password));
      res.fold((l) => emit(AuthFailure(l.message)), (r) => emit(AuthSuccess(r)),);
    },);
  }

}
