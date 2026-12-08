import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctor_hunt/app/features/auth/data/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthService {
  Future<void> signup({
    required String name,
    required String email,
    required String password,
    required bool isAdmin,
  }) async {
    final userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    await userCredential.user?.updateDisplayName(name);
    await FirebaseFirestore.instance
        .collection('users')
        .doc(userCredential.user!.uid)
        .set({'isAdmin': isAdmin});
  }

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final userCredential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
    final firestoreData = await FirebaseFirestore.instance
        .collection('users')
        .doc(userCredential.user!.uid)
        .get();

    return UserModel.fromFirebase(
      userCredential: userCredential,
      firestoreData: firestoreData.data(),
    );
  }

  Future<UserModel> signWithGoogle() async {
    final googleUser = await GoogleSignIn.instance.authenticate();
    final googleAuth = googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );
    final userCredential = await FirebaseAuth.instance.signInWithCredential(
      credential,
    );

    var firestoreData = <String, dynamic>{'isAdmin': false};
    try {
      final userDoc = FirebaseFirestore.instance
          .collection('users')
          .doc(userCredential.user!.uid);
      final snapshot = await userDoc.get();
      final data = snapshot.data();
      if (data == null) {
        await userDoc.set(firestoreData);
      } else {
        firestoreData = data;
      }
    } catch (_) {
    }

    return UserModel.fromFirebase(
      userCredential: userCredential,
      firestoreData: firestoreData,
    );
  }

  Future<void> resetPassword({required String email}) async {
    await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
  }

  Future<void> signOut() => FirebaseAuth.instance.signOut();
}
