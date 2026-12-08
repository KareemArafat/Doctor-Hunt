import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctor_hunt/app/shared/models/doctor_availability_model.dart';

class DoctorModel {
  final String? id;
  final String? photo;
  final String name;
  final String specialty;
  final double rating;
  final int reviews;
  final bool isActive;
  final bool isPopular;
  final DateTime createdAt;
  final int consultationFee;
  final DoctorAvailabilityModel availability;

  DoctorModel({
    this.id,
    this.photo,
    required this.name,
    required this.specialty,
    this.rating = 0,
    this.reviews = 0,
    this.isActive = true,
    this.isPopular = false,
    this.consultationFee = 0,
    DateTime? createdAt,
    required this.availability,
  }) : createdAt = createdAt ?? DateTime.now();

  factory DoctorModel.fromFirebase({
    required Map<String, dynamic> data,
    required String id,
  }) {
    final availability = data['availability'];
    return DoctorModel(
      id: id,
      photo: data['photo'] as String?,
      name: data['name'] as String? ?? '',
      specialty: data['specialty'] as String? ?? '',
      rating: (data['rating'] as num?)?.toDouble() ?? 0,
      reviews: (data['reviews'] as num?)?.toInt() ?? 0,
      isActive: data['isActive'] as bool? ?? true,
      isPopular: data['isPopular'] as bool? ?? false,
      consultationFee: (data['consultationFee'] as num?)?.toInt() ?? 0,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      availability: DoctorAvailabilityModel.fromJson(
        availability is Map
            ? Map<String, dynamic>.from(availability)
            : <String, dynamic>{},
      ),
    );
  }

  Map<String, dynamic> toFirebase() {
    return {
      'isPopular': isPopular,
      'photo': photo,
      'name': name,
      'specialty': specialty,
      'rating': rating,
      'reviews': reviews,
      'isActive': isActive,
      'consultationFee': consultationFee,
      'createdAt': Timestamp.fromDate(createdAt),
      'availability': availability.toJson(),
    };
  }

  DoctorModel copyWith({
    String? id,
    String? photo,
    String? name,
    String? specialty,
    double? rating,
    int? reviews,
    bool? isActive,
    bool? isPopular,
    int? consultationFee,
    DateTime? createdAt,
    DoctorAvailabilityModel? availability,
  }) {
    return DoctorModel(
      id: id ?? this.id,
      photo: photo ?? this.photo,
      name: name ?? this.name,
      specialty: specialty ?? this.specialty,
      rating: rating ?? this.rating,
      reviews: reviews ?? this.reviews,
      isActive: isActive ?? this.isActive,
      isPopular: isPopular ?? this.isPopular,
      consultationFee: consultationFee ?? this.consultationFee,
      createdAt: createdAt ?? this.createdAt,
      availability: availability ?? this.availability,
    );
  }
}
