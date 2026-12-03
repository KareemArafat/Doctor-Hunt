part of 'availability_cubit.dart';

sealed class AvailabilityState {}

final class AvailabilityInitial extends AvailabilityState {}

final class AvailabilityLoading extends AvailabilityState {}

final class AvailabilitySuccess extends AvailabilityState {
  final DoctorAvailabilityModel doctorAvailabilityModel;
  new({required this.doctorAvailabilityModel});
}

final class AvailabilityFailure extends AvailabilityState {
  final String errorMessage;
  new({required this.errorMessage});
}
