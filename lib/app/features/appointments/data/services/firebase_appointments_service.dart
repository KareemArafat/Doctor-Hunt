import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctor_hunt/app/features/appointments/data/models/appointment_model.dart';
import 'package:intl/intl.dart';

class FirebaseAppointmentsService {
  final _appointmentsCollection = FirebaseFirestore.instance.collection(
    'appointments',
  );

  Future<AppointmentModel> bookAppointment({
    required AppointmentModel appointment,
  }) async {
    final existing = await _appointmentsCollection
        .where('doctorId', isEqualTo: appointment.doctorId)
        .where('date', isEqualTo: appointment.date)
        .where('time', isEqualTo: appointment.time)
        .where('status', isEqualTo: AppointmentStatus.upcoming.name)
        .get();

    if (existing.docs.isNotEmpty) {
      throw Exception('This time slot is already booked.');
    }

    final docRef = await _appointmentsCollection.add(appointment.toFirebase());
    return appointment.copyWith(id: docRef.id);
  }

  Future<Map<String, List<String>>> getBookedSlotsByDoctor({
    required String doctorId,
  }) async {
    final snapshot = await _appointmentsCollection
        .where('doctorId', isEqualTo: doctorId)
        .where('status', isEqualTo: AppointmentStatus.upcoming.name)
        .get();

    final Map<String, List<String>> bookedByDate = {};
    for (final doc in snapshot.docs) {
      final data = doc.data();
      final date = data['date'] as String? ?? '';
      final time = data['time'] as String? ?? '';
      if (date.isNotEmpty && time.isNotEmpty) {
        bookedByDate.putIfAbsent(date, () => []).add(time);
      }
    }
    return bookedByDate;
  }

  bool _isPastAppointment(AppointmentModel appointment) {
    final parsedDate = DateTime.tryParse(appointment.date);
    if (parsedDate == null) return false;
    final parsedTime = DateFormat('hh:mm a').tryParse(appointment.time);
    final appointmentDateTime = DateTime(
      parsedDate.year,
      parsedDate.month,
      parsedDate.day,
      parsedTime?.hour ?? 23,
      parsedTime?.minute ?? 59,
    );
    return appointmentDateTime.isBefore(DateTime.now());
  }

  Future<List<AppointmentModel>> getPatientAppointments({
    required String patientId,
  }) async {
    final snapshot = await _appointmentsCollection
        .where('patientId', isEqualTo: patientId)
        .get();

    final now = DateTime.now();
    final batch = FirebaseFirestore.instance.batch();
    bool hasExpired = false;
    final appointments = <AppointmentModel>[];

    for (final doc in snapshot.docs) {
      var model = AppointmentModel.fromFirebase(data: doc.data(), id: doc.id);
      if (model.status == AppointmentStatus.upcoming &&
          _isPastAppointment(model) &&
          now.isAfter(DateTime(2000))) {
        batch.update(doc.reference, {
          'status': AppointmentStatus.completed.name,
        });
        model = model.copyWith(status: AppointmentStatus.completed);
        hasExpired = true;
      }
      appointments.add(model);
    }

    if (hasExpired) {
      await batch.commit();
    }

    return appointments;
  }

  Future<void> cancelAppointment({required String appointmentId}) async {
    await _appointmentsCollection.doc(appointmentId).update({
      'status': AppointmentStatus.cancelled.name,
    });
  }

  Future<void> updateAppointmentDate({
    required String appointmentId,
    required String doctorId,
    required String date,
    required String time,
  }) async {
    final existing = await _appointmentsCollection
        .where('doctorId', isEqualTo: doctorId)
        .where('date', isEqualTo: date)
        .where('time', isEqualTo: time)
        .where('status', isEqualTo: AppointmentStatus.upcoming.name)
        .get();

    final hasConflict = existing.docs.any((doc) => doc.id != appointmentId);
    if (hasConflict) {
      throw Exception('This time slot is already booked.');
    }

    await _appointmentsCollection.doc(appointmentId).update({
      'date': date,
      'time': time,
    });
  }

  Future<void> deleteAppointment({required String appointmentId}) async {
    await _appointmentsCollection.doc(appointmentId).delete();
  }
}
