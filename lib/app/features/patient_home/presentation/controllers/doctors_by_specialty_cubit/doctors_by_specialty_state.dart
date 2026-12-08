part of 'doctors_by_specialty_cubit.dart';

sealed class DoctorsBySpecialtyState {}

final class DoctorsBySpecialtyInitial extends DoctorsBySpecialtyState {}

final class DoctorsBySpecialtyLoading extends DoctorsBySpecialtyState {}

final class DoctorsBySpecialtySuccess extends DoctorsBySpecialtyState {
  final List<DoctorModel> doctorsList;
  DoctorsBySpecialtySuccess({required this.doctorsList});
}

final class DoctorsBySpecialtyFailure extends DoctorsBySpecialtyState {
  final String message;
  DoctorsBySpecialtyFailure({required this.message});
}
