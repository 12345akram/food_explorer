import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_explorer/features/auth/data/repos/auth_repo_impl.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.authRepoImpl) : super(LoginInitial());
  final AuthRepoImpl authRepoImpl;

  Future signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final result = await authRepoImpl.singInWithEmailAndPassword(
      email: email,
      password: password,
    );
    result.fold(
      (failure) {
        emit(LoginFailure(errorMessage: failure.message));
      },
      (creadinatl) {
        emit(LoginSuccess(userCredential: creadinatl));
      },
    );
  }

  Future signInWithGoogle() async {
    final result = await authRepoImpl.singInWithGoogle();
    result.fold(
      (failure) {
        emit(LoginFailure(errorMessage: failure.message));
      },
      (creadinatl) {
        emit(LoginSuccess(userCredential: creadinatl));
      },
    );
  }
}
