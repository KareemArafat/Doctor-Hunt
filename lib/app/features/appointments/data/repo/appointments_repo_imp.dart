import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/app/core/utils/errors.dart';
import 'package:doctor_hunt/app/features/appointments/data/models/appointment_model.dart';
import 'package:doctor_hunt/app/features/appointments/data/repo/appointments_repo.dart';
import 'package:doctor_hunt/app/features/appointments/data/services/firebase_appointments_service.dart';

class AppointmentsRepoImp extends AppointmentsRepo {
  AppointmentsRepoImp({required this.firebaseAppointmentsService});

  final FirebaseAppointmentsService firebaseAppointmentsService;

  @override
  Future<Either<Errors, AppointmentModel>> bookAppointment({
    required AppointmentModel appointment,
  }) async {
    try {
      final result = await firebaseAppointmentsService.bookAppointment(
        appointment: appointment,
      );
      return right(result);
    } catch (e) {
      return left(Errors.fromException(e));
    }
  }

  @override
  Future<Either<Errors, Map<String, List<String>>>> getBookedSlotsByDoctor({
    required String doctorId,
  }) async {
    try {
      final result = await firebaseAppointmentsService.getBookedSlotsByDoctor(
        doctorId: doctorId,
      );
      return right(result);
    } catch (e) {
      return left(Errors.fromException(e));
    }
  }

  @override
  Future<Either<Errors, List<AppointmentModel>>> getPatientAppointments({
    required String patientId,
  }) async {
    try {
      final result = await firebaseAppointmentsService.getPatientAppointments(
        patientId: patientId,
      );
      return right(result);
    } catch (e) {
      return left(Errors.fromException(e));
    }
  }

  @override
  Future<Either<Errors, void>> cancelAppointment({
    required String appointmentId,
  }) async {
    try {
      await firebaseAppointmentsService.cancelAppointment(
        appointmentId: appointmentId,
      );
      return right(null);
    } catch (e) {
      return left(Errors.fromException(e));
    }
  }

  @override
  Future<Either<Errors, void>> updateAppointmentDate({
    required String appointmentId,
    required String doctorId,
    required String date,
    required String time,
  }) async {
    try {
      await firebaseAppointmentsService.updateAppointmentDate(
        appointmentId: appointmentId,
        doctorId: doctorId,
        date: date,
        time: time,
      );
      return right(null);
    } catch (e) {
      return left(Errors.fromException(e));
    }
  }

  @override
  Future<Either<Errors, void>> deleteAppointment({
    required String appointmentId,
  }) async {
    try {
      await firebaseAppointmentsService.deleteAppointment(
        appointmentId: appointmentId,
      );
      return right(null);
    } catch (e) {
      return left(Errors.fromException(e));
    }
  }
}
