import 'package:doctor_hunt/app/features/auth/data/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctor_hunt/app/shared/functions/upload_image.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseSettingsService {
  Future<UserModel> editProfile({required UserModel userModel}) async {
    final user = FirebaseAuth.instance.currentUser!;
    var photo = userModel.photo;

    if (photo != null &&
        photo.isNotEmpty &&
        !photo.startsWith('http') &&
        !photo.startsWith('data:')) {
      photo = await storeImage(path: photo);
    }

    final authPhoto = photo != null && photo.startsWith('http')
        ? photo
        : user.photoURL;
    await user.updateProfile(displayName: userModel.name, photoURL: authPhoto);

    final updatedUser = userModel.copyWith(photo: photo);
    await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
      'name': updatedUser.name,
      'photo': updatedUser.photo,
    }, SetOptions(merge: true));
    return updatedUser;
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    final credential = EmailAuthProvider.credential(
      email: user!.email!,
      password: currentPassword,
    );
    await user.reauthenticateWithCredential(credential);
    await user.updatePassword(newPassword);
  }
}
