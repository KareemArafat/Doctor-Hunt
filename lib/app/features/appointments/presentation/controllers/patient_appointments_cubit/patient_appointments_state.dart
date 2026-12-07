part of 'patient_appointments_cubit.dart';

sealed class PatientAppointmentsState {}

final class PatientAppointmentsInitial extends PatientAppointmentsState {}

final class PatientAppointmentsLoading extends PatientAppointmentsState {}

final class PatientAppointmentsSuccess extends PatientAppointmentsState {
  final List<AppointmentModel> appointments;
  final Set<String> loadingAppointmentIds;

  PatientAppointmentsSuccess({
    required this.appointments,
    this.loadingAppointmentIds = const {},
  });
}

final class PatientAppointmentsFailure extends PatientAppointmentsState {
  final String errorMessage;
  PatientAppointmentsFailure({required this.errorMessage});
}
