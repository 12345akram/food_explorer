import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:food_explorer/core/errors/failures.dart';
import 'package:food_explorer/core/network/Firebase_Auth_Service.dart';
import 'package:food_explorer/features/auth/data/repos/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final FirebaseAuthService firebaseAuthService;

  AuthRepoImpl({required this.firebaseAuthService});
  @override
  Future<Either<Failure, UserCredential>> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await firebaseAuthService
          .createUserWithEmailAndPassword(email: email, password: password);
      return right(credential);
    } on FirebaseAuthException catch (e) {
      log('Auth Repo Impl create user with email FirebAuth ${e.toString()} ');
      return left(FirebaseAuthFailure.failureFromFirebaseAuthException(e));
    } catch (e) {
      log('Auth Repo Impl create user with email catch ${e.toString()} ');
      return left(ServerFailure('something went wrong, please try agin'));
    }
  }

  @override
  Future<Either<Failure, UserCredential>> singInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await firebaseAuthService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return right(credential);
    } on FirebaseAuthException catch (e) {
      log('Auth Repo Impl signin user with email FirebAuth ${e.toString()} ');
      return left(FirebaseAuthFailure.failureFromFirebaseAuthException(e));
    } catch (e) {
      log('Auth Repo Impl signin user with email catch ${e.toString()} ');
      return left(ServerFailure('something went wrong, please try agin'));
    }
  }

  @override
  Future<Either<Failure, UserCredential>> singInWithGoogle() async {
    try {
      final credential = await firebaseAuthService.signInWithGoogle();
      return right(credential);
    } on FirebaseAuthException catch (e) {
      log('Auth Repo Impl signin user with googel FirebAuth ${e.toString()} ');
      return left(FirebaseAuthFailure.failureFromFirebaseAuthException(e));
    } catch (e) {
      log('Auth Repo Impl signin user with googel catch ${e.toString()} ');
      return left(ServerFailure('something went wrong, please try agin'));
    }
  }
}
