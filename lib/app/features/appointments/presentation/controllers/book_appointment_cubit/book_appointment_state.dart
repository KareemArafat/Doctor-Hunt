part of 'book_appointment_cubit.dart';

sealed class BookAppointmentState {}

final class BookAppointmentInitial extends BookAppointmentState {}

final class BookedSlotsLoading extends BookAppointmentState {}

final class BookedSlotsLoaded extends BookAppointmentState {
  final Map<String, List<String>> bookedSlotsByDate;
  BookedSlotsLoaded({required this.bookedSlotsByDate});
}

final class BookedSlotsFailure extends BookAppointmentState {
  final String errorMessage;
  BookedSlotsFailure({required this.errorMessage});
}

final class BookAppointmentLoading extends BookAppointmentState {}

final class BookAppointmentSuccess extends BookAppointmentState {
  final AppointmentModel appointment;
  BookAppointmentSuccess({required this.appointment});
}

final class BookAppointmentFailure extends BookAppointmentState {
  final String errorMessage;
  BookAppointmentFailure({required this.errorMessage});
}

final class UpdateAppointmentSuccess extends BookAppointmentState {}
