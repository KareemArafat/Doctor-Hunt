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
    final workingDays = json['workingDays'];
    final slotDuration = json['slotDuration'];
    return DoctorAvailabilityModel(
      workingDays: workingDays is List
          ? workingDays.map((day) => day.toString()).toList()
          : const [],
      startTime: json['startTime'] is String ? json['startTime'] as String : '',
      endTime: json['endTime'] is String ? json['endTime'] as String : '',
      slotDuration: slotDuration is num ? slotDuration.toInt() : 30,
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
