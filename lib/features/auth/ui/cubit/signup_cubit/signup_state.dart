part of 'signup_cubit.dart';

sealed class SignupState {}

final class SignupInitial extends SignupState {}

final class SignupSuccess extends SignupState {
  final UserCredential userCredential;

  SignupSuccess({required this.userCredential});
}

final class SignupFaliure extends SignupState {
  final String errorMessage;

  SignupFaliure({required this.errorMessage});
}

final class SignupLoading extends SignupState {}
