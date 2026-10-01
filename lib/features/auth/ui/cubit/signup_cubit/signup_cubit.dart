import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_explorer/features/auth/data/repos/auth_repo_impl.dart';

part 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  SignupCubit(this.authRepoImpl) : super(SignupInitial());
  final AuthRepoImpl authRepoImpl;

  Future createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    emit(SignupLoading());
    final result = await authRepoImpl.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    result.fold(
      (faliure) {
        emit(SignupFaliure(errorMessage: faliure.message));
      },
      (creadinal) {
        emit(SignupSuccess(userCredential: creadinal));
      },
    );
  }
}
