import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/app/core/utils/errors.dart';
import 'package:doctor_hunt/app/features/review/data/models/rating_summary.dart';
import 'package:doctor_hunt/app/features/review/data/repo/review_repo.dart';
import 'package:doctor_hunt/app/features/review/data/service/firebase_review_service.dart';

class ReviewRepoImp extends ReviewRepo {
  ReviewRepoImp({required this.firebaseReviewService});

  final FirebaseReviewService firebaseReviewService;

  @override
  Future<Either<Errors, int>> getMyRating({
    required String doctorId,
    required String patientId,
  }) async {
    try {
      final result = await firebaseReviewService.getMyRating(
        doctorId: doctorId,
        patientId: patientId,
      );
      return right(result);
    } catch (e) {
      return left(Errors.fromException(e));
    }
  }

  @override
  Future<Either<Errors, RatingSummary>> getSummary({
    required String doctorId,
  }) async {
    try {
      final result = await firebaseReviewService.getSummary(doctorId: doctorId);
      return right(result);
    } catch (e) {
      return left(Errors.fromException(e));
    }
  }

  @override
  Future<Either<Errors, RatingSummary>> submitRating({
    required String doctorId,
    required String patientId,
    required String patientName,
    required int rating,
  }) async {
    try {
      final result = await firebaseReviewService.submitRating(
        doctorId: doctorId,
        patientId: patientId,
        patientName: patientName,
        rating: rating,
      );
      return right(result);
    } catch (e) {
      return left(Errors.fromException(e));
    }
  }
}
