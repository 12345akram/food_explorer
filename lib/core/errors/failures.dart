import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class Failure {
  final String message;
  const Failure(this.message);
}

class ServerFailure extends Failure {
  const ServerFailure([String message = 'حدث خطأ في الاتصال بالخادم']) : super(message);
}

class AuthFailure extends Failure {
  const AuthFailure([String message = 'فشل التحقق من الحساب']) : super(message);
}

class UnknownFailure extends Failure {
  const UnknownFailure([String message = 'حدث خطأ غير متوقع']) : super(message);
}

class FirebaseAuthFailure extends Failure {
  FirebaseAuthFailure(super.message);
  factory FirebaseAuthFailure.failureFromFirebaseAuthException(
    FirebaseAuthException e,
  ) {
    if (e.code == 'weak-password') {
      return FirebaseAuthFailure('weak-password');
    } else if (e.code == 'email-already-in-use') {
      return FirebaseAuthFailure('Email is already in use');
    } else if (e.code == 'invalid-email') {
      return FirebaseAuthFailure('Email is not valid');
    } else if (e.code == 'invalid-credential') {
      return FirebaseAuthFailure('Email or password is not correct');
    } else if (e.code == 'user-not-found') {
      return FirebaseAuthFailure('user not found');
    } else if (e.code == 'user-disabled') {
      return FirebaseAuthFailure('user disabled');
    } else if (e.code == 'too-many-requests') {
      return FirebaseAuthFailure('too many requests');
    } else if (e.code == 'operation-not-allowed') {
      return FirebaseAuthFailure('operation not allowed');
    }
    return FirebaseAuthFailure(e.message!);
  }
}



Failure failureFromDioException(DioException exception) {
  switch (exception.type) {
    case DioExceptionType.connectionTimeout:
      return const ServerFailure('Connection timeout with API server.');

    case DioExceptionType.sendTimeout:
      return const ServerFailure('Send timeout with API server.');

    case DioExceptionType.receiveTimeout:
      return const ServerFailure('Receive timeout with API server.');

    case DioExceptionType.transformTimeout:
      return const ServerFailure('Transform timeout with API server.');

    case DioExceptionType.badCertificate:
      return const ServerFailure('Bad certificate from API server.');

    case DioExceptionType.connectionError:
      return const ServerFailure('No internet connection.');

    case DioExceptionType.cancel:
      return const ServerFailure('Request to API server was cancelled.');

    case DioExceptionType.badResponse:
      return failureFromResponse(exception.response?.statusCode);

    case DioExceptionType.unknown:
      return const ServerFailure(
        'An unexpected error occurred. Please try again.',
      );
  }
}

Failure failureFromResponse(int? statusCode) {
  switch (statusCode) {
    case 400:
      return const ServerFailure('Bad request.');

    case 401:
      return const ServerFailure('Unauthorized. Please login again.');

    case 403:
      return const ServerFailure(
        'You do not have permission to access this resource.',
      );

    case 404:
      return const ServerFailure('Resource not found.');

    case 422:
      return const ServerFailure('Validation error.');

    case 500:
      return const ServerFailure('Internal server error.');

    case 502:
      return const ServerFailure('Bad gateway.');

    case 503:
      return const ServerFailure('Service unavailable.');

    case 504:
      return const ServerFailure('Gateway timeout.');

    default:
      return const ServerFailure('An error occurred. Please try again.');
  }
}

Failure failureFromFirebaseAuthException(FirebaseAuthException e) {
  if (e.code == 'weak-password') {
    return const ServerFailure('weak-password');
  } else if (e.code == 'email-already-in-use') {
    return const ServerFailure('email-already-in-use');
  }
  return const ServerFailure('An error occurred. Please try again.');
}
