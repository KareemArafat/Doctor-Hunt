import 'package:cloud_firestore/cloud_firestore.dart';

enum AppointmentStatus { upcoming, completed, cancelled }

class AppointmentModel {
  // Booking Details
  final String? id;
  final String date;
  final String time;
  final AppointmentStatus status;
  final DateTime createdAt;

  //  Doctor Details
  final String doctorId;
  final String doctorName;
  final String doctorSpecialty;
  final String? doctorPhoto;
  final int consultationFee;

  //  Patient Details
  final String patientId;

  AppointmentModel({
    this.id,
    required this.date,
    required this.time,
    this.status = AppointmentStatus.upcoming,
    DateTime? createdAt,
    required this.doctorId,
    required this.doctorName,
    required this.doctorSpecialty,
    this.doctorPhoto,
    required this.consultationFee,
    required this.patientId,
  }) : createdAt = createdAt ?? DateTime.now();

  factory AppointmentModel.fromFirebase({
    required Map<String, dynamic> data,
    required String id,
  }) {
    return AppointmentModel(
      id: id,
      date: data['date'] ?? '',
      time: data['time'] ?? '',
      status: AppointmentStatus.values.firstWhere(
        (e) => e.name == data['status'],
        orElse: () => AppointmentStatus.upcoming,
      ),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      doctorId: data['doctorId'] ?? '',
      doctorName: data['doctorName'] ?? '',
      doctorSpecialty: data['doctorSpecialty'] ?? '',
      doctorPhoto: data['doctorPhoto'],
      consultationFee: data['consultationFee'] ?? 0,
      patientId: data['patientId'] ?? '',
    );
  }

  Map<String, dynamic> toFirebase() {
    return {
      'date': date,
      'time': time,
      'status': status.name,
      'createdAt': Timestamp.fromDate(createdAt),
      'doctorId': doctorId,
      'doctorName': doctorName,
      'doctorSpecialty': doctorSpecialty,
      'doctorPhoto': doctorPhoto,
      'consultationFee': consultationFee,
      'patientId': patientId,
    };
  }

  AppointmentModel copyWith({
    String? id,
    String? date,
    String? time,
    AppointmentStatus? status,
    DateTime? createdAt,
    String? doctorId,
    String? doctorName,
    String? doctorSpecialty,
    String? doctorPhoto,
    int? consultationFee,
    String? patientId,
  }) {
    return AppointmentModel(
      id: id ?? this.id,
      date: date ?? this.date,
      time: time ?? this.time,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      doctorId: doctorId ?? this.doctorId,
      doctorName: doctorName ?? this.doctorName,
      doctorSpecialty: doctorSpecialty ?? this.doctorSpecialty,
      doctorPhoto: doctorPhoto ?? this.doctorPhoto,
      consultationFee: consultationFee ?? this.consultationFee,
      patientId: patientId ?? this.patientId,
    );
  }
}
