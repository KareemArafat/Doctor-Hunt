import 'package:doctor_hunt/app/core/utils/get_it.dart';
import 'package:doctor_hunt/app/features/review/data/models/rating_summary.dart';
import 'package:doctor_hunt/app/features/review/data/repo/review_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'review_state.dart';

final ValueNotifier<int> ratingRevision = ValueNotifier<int>(0);

class ReviewCubit extends Cubit<ReviewState> {
  ReviewCubit() : super(const ReviewLoaded());

  final ReviewRepo _reviewRepo = getIt<ReviewRepo>();

  Future<void> loadRating({
    required String doctorId,
    required String patientId,
  }) async {
    final summaryResult = await _reviewRepo.getSummary(doctorId: doctorId);
    if (isClosed) return;
    final RatingSummary? summary = summaryResult.fold((_) => null, (r) => r);

    final mineResult = await _reviewRepo.getMyRating(
      doctorId: doctorId,
      patientId: patientId,
    );
    if (isClosed) return;

    final average = summary?.average ?? state.average;
    final count = summary?.count ?? state.count;

    mineResult.fold(
      (l) => emit(
        ReviewFailure(
          message: l.errorMessage,
          myRating: state.myRating,
          average: average,
          count: count,
        ),
      ),
      (r) => emit(ReviewLoaded(myRating: r, average: average, count: count)),
    );
  }

  Future<void> submitRating({
    required String doctorId,
    required String patientId,
    required String patientName,
    required int rating,
  }) async {
    if (state.isSubmitting) return;
    final previousRating = state.myRating;
    emit(
      ReviewLoaded(
        myRating: rating,
        isSubmitting: true,
        average: state.average,
        count: state.count,
      ),
    );

    final result = await _reviewRepo.submitRating(
      doctorId: doctorId,
      patientId: patientId,
      patientName: patientName,
      rating: rating,
    );
    if (isClosed) return;
    result.fold(
      (l) => emit(
        ReviewFailure(
          message: l.errorMessage,
          myRating: previousRating,
          average: state.average,
          count: state.count,
        ),
      ),
      (summary) => emit(
        ReviewLoaded(
          myRating: rating,
          justSubmitted: true,
          average: summary.average,
          count: summary.count,
        ),
      ),
    );
  }
}
