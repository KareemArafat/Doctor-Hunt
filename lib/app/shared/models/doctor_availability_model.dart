class DoctorAvailabilityModel {
  final List<String> workingDays;
  final String startTime;
  final String endTime;
  final int slotDuration;

  DoctorAvailabilityModel({
    required this.workingDays,
    required this.startTime,
    required this.endTime,
    required this.slotDuration,
  });

  factory DoctorAvailabilityModel.fromJson(Map<String, dynamic> json) {
    return DoctorAvailabilityModel(
      workingDays: List<String>.from(json['workingDays']),
      startTime: json['startTime'],
      endTime: json['endTime'],
      slotDuration: json['slotDuration'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'workingDays': workingDays,
      'startTime': startTime,
      'endTime': endTime,
      'slotDuration': slotDuration,
    };
  }
}
