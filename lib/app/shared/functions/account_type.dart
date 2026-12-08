import 'package:firebase_auth/firebase_auth.dart';

bool usesGoogleSignIn() {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) return false;
  return user.providerData.any((info) => info.providerId == 'google.com');
}
