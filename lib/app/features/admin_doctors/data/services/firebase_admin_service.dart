import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctor_hunt/app/shared/models/doctor_availability_model.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';

class FirebaseAdminService {
  final _doctorsCollection = FirebaseFirestore.instance.collection('doctors');

  Future<List<DoctorModel>> getAllDoctors() async {
    final result = await _doctorsCollection.get();
    final doctors = result.docs.map((doc) {
      return DoctorModel.fromFirebase(data: doc.data(), id: doc.id);
    }).toList();
    return doctors;
  }

  Future<DoctorModel> createDoctor({required DoctorModel doctorModel}) async {
    final docRef = await _doctorsCollection.add(doctorModel.toFirebase());
    return doctorModel.copyWith(id: docRef.id);
  }

  Future<void> editDoctor({required DoctorModel doctorModel}) async {
    await _doctorsCollection
        .doc(doctorModel.id)
        .update(doctorModel.toFirebase());
  }

  Future<void> deleteDoctor({required String id}) async {
    await _doctorsCollection.doc(id).delete();
  }

  Future<void> editDoctorAvailability({
    required String doctorId,
    required DoctorAvailabilityModel availability,
  }) async {
    await _doctorsCollection.doc(doctorId).update({
      'availability': availability.toJson(),
    });
  }
}
