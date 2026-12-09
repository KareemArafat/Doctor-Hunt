import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseFavService {
  static const int _whereInLimit = 30;

  CollectionReference favCollection() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw StateError('No signed in user');
    }
    return FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('favorites');
  }

  Future<void> addFav({required String doctorId}) async {
    await favCollection().doc(doctorId).set({'doctorId': doctorId});
  }

  Future<void> removeFav({required String doctorId}) async {
    await favCollection().doc(doctorId).delete();
  }

  Future<bool> checkFav({required String doctorId}) async {
    final doc = await favCollection().doc(doctorId).get();
    return doc.exists;
  }

  Stream<List<DoctorModel>> getAllFav() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return Stream.value(<DoctorModel>[]);

    return FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('favorites')
        .snapshots()
        .asyncMap((snapshot) async {
          final doctorIds = snapshot.docs.map((doc) => doc.id).toList();

          if (doctorIds.isEmpty) return <DoctorModel>[];

          final doctors = <DoctorModel>[];
          for (
            var index = 0;
            index < doctorIds.length;
            index += _whereInLimit
          ) {
            final end = index + _whereInLimit < doctorIds.length
                ? index + _whereInLimit
                : doctorIds.length;
            final doctorsSnapshot = await FirebaseFirestore.instance
                .collection('doctors')
                .where(
                  FieldPath.documentId,
                  whereIn: doctorIds.sublist(index, end),
                )
                .get();
            doctors.addAll(
              doctorsSnapshot.docs.map(
                (doc) => DoctorModel.fromFirebase(data: doc.data(), id: doc.id),
              ),
            );
          }
          return doctors;
        });
  }
}
