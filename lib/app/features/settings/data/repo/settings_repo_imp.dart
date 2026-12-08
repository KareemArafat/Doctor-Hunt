import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/app/core/utils/errors.dart';
import 'package:doctor_hunt/app/core/utils/shared_pref.dart';
import 'package:doctor_hunt/app/features/auth/data/models/user_model.dart';
import 'package:doctor_hunt/app/features/settings/data/repo/settings_repo.dart';
import 'package:doctor_hunt/app/features/settings/data/service/firebase_settings_service.dart';

class SettingsRepoImp extends SettingsRepo {
  final FirebaseSettingsService firebaseSettingsService;
  SettingsRepoImp({required this.firebaseSettingsService});

  @override
  Future<Either<Errors, void>> editProfile({
    required UserModel userModel,
  }) async {
    try {
      final updatedUser = await firebaseSettingsService.editProfile(
        userModel: userModel,
      );
      await SharedPref.setUserModel(updatedUser);
      return right(null);
    } catch (e) {
      return left(Errors.fromException(e));
    }
  }

  @override
  Future<Either<Errors, void>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      await firebaseSettingsService.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
      return right(null);
    } catch (e) {
      return left(Errors.fromException(e));
    }
  }
}
