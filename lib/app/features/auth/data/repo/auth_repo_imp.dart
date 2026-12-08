import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/app/core/utils/errors.dart';
import 'package:doctor_hunt/app/features/auth/data/models/user_model.dart';
import 'package:doctor_hunt/app/features/auth/data/repo/auth_repo.dart';
import 'package:doctor_hunt/app/features/auth/data/service/firebase_auth_service.dart';

class AuthRepoImp extends AuthRepo {
  AuthRepoImp({required this.firebaseAuthService});

  static const String _roleMismatch =
      'This account is registered with a different role. Pick the other type and try again.';
  final FirebaseAuthService firebaseAuthService;

  @override
  Future<Either<Errors, void>> signup({
    required String name,
    required String email,
    required String password,
    required bool isAdmin,
  }) async {
    try {
      await firebaseAuthService.signup(
        name: name,
        email: email,
        password: password,
        isAdmin: isAdmin,
      );
      return right(null);
    } catch (e) {
      return left(Errors.fromException(e));
    }
  }

  @override
  Future<Either<Errors, UserModel>> login({
    required String email,
    required String password,
    required bool isAdmin,
  }) async {
    try {
      final result = await firebaseAuthService.login(
        email: email,
        password: password,
      );
      if (isAdmin != result.isAdmin) {
        await firebaseAuthService.signOut();
        return left(const Errors(errorMessage: _roleMismatch));
      }
      return right(result);
    } catch (e) {
      return left(Errors.fromException(e));
    }
  }

  @override
  Future<Either<Errors, UserModel>> signWithGoogle() async {
    try {
      final result = await firebaseAuthService.signWithGoogle();
      if (result.isAdmin) {
        await firebaseAuthService.signOut();
        return left(const Errors(errorMessage: _roleMismatch));
      }
      return right(result);
    } catch (e) {
      return left(Errors.fromException(e));
    }
  }

  @override
  Future<Either<Errors, void>> forgotPassword({required String email}) async {
    try {
      await firebaseAuthService.resetPassword(email: email);
      return right(null);
    } catch (e) {
      return left(Errors.fromException(e));
    }
  }

  @override
  Future<Either<Errors, void>> signOut() async {
    try {
      await firebaseAuthService.signOut();
      return right(null);
    } catch (e) {
      return left(Errors.fromException(e));
    }
  }
}
