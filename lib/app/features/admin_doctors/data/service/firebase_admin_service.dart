import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctor_hunt/app/shared/functions/upload_image.dart';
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
    final data = await _doctorData(doctorModel);
    final docRef = await _doctorsCollection.add(data);
    return doctorModel.copyWith(id: docRef.id);
  }

  Future<void> editDoctor({required DoctorModel doctorModel}) async {
    final data = await _doctorData(doctorModel);
    await _doctorsCollection.doc(doctorModel.id).update(data);
  }

  Future<Map<String, dynamic>> _doctorData(DoctorModel doctorModel) async {
    final data = doctorModel.toFirebase();
    final photo = doctorModel.photo;
    if (photo == null ||
        photo.isEmpty ||
        photo.startsWith('http') ||
        photo.startsWith('data:')) {
      return data;
    }
    final stored = await storeImage(path: photo);
    if (stored == null) {
      data.remove('photo');
    } else {
      data['photo'] = stored;
    }
    return data;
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
