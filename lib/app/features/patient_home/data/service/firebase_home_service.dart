import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';

class FirebaseHomeService {
  final doctorsCollection = FirebaseFirestore.instance.collection('doctors');

  List<DoctorModel> _active(QuerySnapshot<Map<String, dynamic>> result) {
    return result.docs
        .map((e) => DoctorModel.fromFirebase(data: e.data(), id: e.id))
        .where((doctor) => doctor.isActive)
        .toList();
  }

  Future<List<DoctorModel>> getDoctorsBySpecialty({
    required String specialty,
  }) async {
    final result = await doctorsCollection
        .where('specialty', isEqualTo: specialty)
        .get();
    return _active(result);
  }

  Future<List<DoctorModel>> getPopularDoctors() async {
    final result = await doctorsCollection
        .where('isPopular', isEqualTo: true)
        .limit(20)
        .get();
    return _active(result).take(10).toList();
  }

  Future<DoctorModel?> getDoctorById({required String doctorId}) async {
    final snapshot = await doctorsCollection.doc(doctorId).get();
    final data = snapshot.data();
    if (data == null) return null;
    return DoctorModel.fromFirebase(data: data, id: snapshot.id);
  }

  Future<List<DoctorModel>> getAllActiveDoctors() async {
    final result = await doctorsCollection.get();
    return _active(result);
  }

  Future<List<DoctorModel>> getTopRatedDoctors() async {
    final result = await doctorsCollection
        .where('rating', isGreaterThan: 3)
        .orderBy('rating', descending: true)
        .limit(20)
        .get();
    return _active(result).take(10).toList();
  }
}
