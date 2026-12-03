import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/app/core/utils/errors.dart';
import 'package:doctor_hunt/app/shared/models/doctor_availability_model.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';

abstract class AdminRepo {
  Future<Either<Errors, List<DoctorModel>>> getAllDoctors();

  Future<Either<Errors, DoctorModel>> createDoctor({
    required DoctorModel doctorModel,
  });

  Future<Either<Errors, void>> editDoctor({required DoctorModel doctorModel});

  Future<Either<Errors, void>> deleteDoctor({required String id});

  Future<Either<Errors, void>> editDoctorAvailability({
    required String doctorId,
    required DoctorAvailabilityModel availability,
  });
}
