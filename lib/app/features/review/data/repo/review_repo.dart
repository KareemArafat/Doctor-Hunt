import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/app/core/utils/errors.dart';
import 'package:doctor_hunt/app/features/review/data/models/rating_summary.dart';

abstract class ReviewRepo {
  Future<Either<Errors, int>> getMyRating({
    required String doctorId,
    required String patientId,
  });

  Future<Either<Errors, RatingSummary>> getSummary({required String doctorId});

  Future<Either<Errors, RatingSummary>> submitRating({
    required String doctorId,
    required String patientId,
    required String patientName,
    required int rating,
  });
}
