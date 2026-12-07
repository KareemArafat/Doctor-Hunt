import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/app/core/utils/errors.dart';
import 'package:doctor_hunt/app/core/utils/shared_pref.dart';
import 'package:doctor_hunt/app/features/auth/data/models/user_model.dart';
import 'package:doctor_hunt/app/features/auth/data/repo/auth_repo.dart';
import 'package:doctor_hunt/app/features/auth/data/service/firebase_auth_service.dart';

class AuthRepoImp extends AuthRepo {
  AuthRepoImp({required this.firebaseAuthService});
  final FirebaseAuthService firebaseAuthService;

  @override
  Future<Either<Errors, void>> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      await firebaseAuthService.signup(
        name: name,
        email: email,
        password: password,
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
  }) async {
    try {
      final result = await firebaseAuthService.login(
        email: email,
        password: password,
      );
      final type = await SharedPref.getIsAdmin();
      if (type != result.isAdmin) {
        return left(const Errors(errorMessage: 'Error type'));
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
