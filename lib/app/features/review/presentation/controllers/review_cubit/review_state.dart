part of 'review_cubit.dart';

sealed class ReviewState {
  final int myRating;
  final bool isSubmitting;
  final double average;
  final int count;

  const ReviewState({
    this.myRating = 0,
    this.isSubmitting = false,
    this.average = 0,
    this.count = 0,
  });
}

final class ReviewLoaded extends ReviewState {
  final bool justSubmitted;

  const ReviewLoaded({
    super.myRating,
    super.isSubmitting,
    super.average,
    super.count,
    this.justSubmitted = false,
  });
}

final class ReviewFailure extends ReviewState {
  final String message;

  const ReviewFailure({
    required this.message,
    super.myRating,
    super.average,
    super.count,
  });
}
