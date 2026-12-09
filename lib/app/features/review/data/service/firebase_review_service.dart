import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctor_hunt/app/features/review/data/models/rating_summary.dart';

class FirebaseReviewService {
  CollectionReference<Map<String, dynamic>> _reviews(String doctorId) {
    return FirebaseFirestore.instance
        .collection('doctors')
        .doc(doctorId)
        .collection('reviews');
  }

  Future<int> getMyRating({
    required String doctorId,
    required String patientId,
  }) async {
    final doc = await _reviews(doctorId).doc(patientId).get();
    final data = doc.data();
    if (data == null) return 0;
    return (data['rating'] as num?)?.toInt() ?? 0;
  }

  Future<RatingSummary> getSummary({required String doctorId}) {
    return _summary(_reviews(doctorId));
  }

  Future<RatingSummary> submitRating({
    required String doctorId,
    required String patientId,
    required String patientName,
    required int rating,
  }) async {
    final reviews = _reviews(doctorId);

    await reviews.doc(patientId).set({
      'patientId': patientId,
      'patientName': patientName,
      'rating': rating,
      'updatedAt': Timestamp.now(),
    }, SetOptions(merge: true));

    final summary = await _summary(reviews);

    try {
      await FirebaseFirestore.instance
          .collection('doctors')
          .doc(doctorId)
          .update({'rating': summary.average, 'reviews': summary.count});
    } catch (_) {}

    return summary;
  }

  Future<RatingSummary> _summary(
    CollectionReference<Map<String, dynamic>> reviews,
  ) async {
    final snapshot = await reviews.get();
    if (snapshot.docs.isEmpty) return RatingSummary.empty;

    final sum = snapshot.docs.fold<int>(0, (value, doc) {
      return value + ((doc.data()['rating'] as num?)?.toInt() ?? 0);
    });
    final average = double.parse(
      (sum / snapshot.docs.length).toStringAsFixed(1),
    );
    return RatingSummary(average: average, count: snapshot.docs.length);
  }
}
