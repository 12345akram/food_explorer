import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:food_explorer/core/errors/failures.dart';


abstract class AuthRepo {
  Future<Either<Failure, UserCredential>> createUserWithEmailAndPassword({
    required String email,
    required String password,
  });
  Future<Either<Failure, UserCredential>> singInWithEmailAndPassword({
    required String email,
    required String password,
  });
  Future<Either<Failure, UserCredential>> singInWithGoogle();
}
