import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/base_state.dart';
import '../data/repositories/auth_repository.dart';

class AuthCubit extends Cubit<BaseState> {
  final AuthRepository authRepository;

  AuthCubit(this.authRepository) : super(InitialState());

  // تسجيل الحساب
  Future<void> register(String email, String password) async {
    emit(LoadingState());
    try {
      final userCredential = await authRepository.registerWithEmail(
        email: email,
        password: password,
      );
      emit(SuccessState(userCredential.user));
    } catch (e) {
      emit(ErrorState(e.toString().replaceAll('Exception: ', '')));
    }
  }

  // تسجيل الدخول
  Future<void> login(String email, String password) async {
    emit(LoadingState());
    try {
      final userCredential = await authRepository.loginWithEmail(
        email: email,
        password: password,
      );
      emit(SuccessState(userCredential.user));
    } catch (e) {
      emit(ErrorState(e.toString().replaceAll('Exception: ', '')));
    }
  }

  // تسجيل الخروج
  Future<void> logout() async {
    await authRepository.logout();
    emit(InitialState());
  }
}