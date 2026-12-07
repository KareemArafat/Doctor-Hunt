import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/app/core/utils/errors.dart';
import 'package:doctor_hunt/app/features/appointments/data/models/appointment_model.dart';

abstract class AppointmentsRepo {
  Future<Either<Errors, AppointmentModel>> bookAppointment({
    required AppointmentModel appointment,
  });

  Future<Either<Errors, Map<String, List<String>>>> getBookedSlotsByDoctor({
    required String doctorId,
  });

  Future<Either<Errors, List<AppointmentModel>>> getPatientAppointments({
    required String patientId,
  });

  Future<Either<Errors, void>> cancelAppointment({
    required String appointmentId,
  });

  Future<Either<Errors, void>> updateAppointmentDate({
    required String appointmentId,
    required String doctorId,
    required String date,
    required String time,
  });

  Future<Either<Errors, void>> deleteAppointment({
    required String appointmentId,
  });
}
