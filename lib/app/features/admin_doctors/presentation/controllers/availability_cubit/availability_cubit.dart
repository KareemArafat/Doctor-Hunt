import 'package:doctor_hunt/app/core/utils/get_it.dart';
import 'package:doctor_hunt/app/features/admin_doctors/data/repo/admin_repo.dart';
import 'package:doctor_hunt/app/shared/models/doctor_availability_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'availability_state.dart';

class AvailabilityCubit extends Cubit<AvailabilityState> {
  AvailabilityCubit() : super(AvailabilityInitial());

  final AdminRepo _adminRepo = getIt<AdminRepo>();

  Future<void> editAvailabilityDoctor({
    required String doctorId,
    required DoctorAvailabilityModel availability,
  }) async {
    if (state is AvailabilityLoading) return;
    emit(AvailabilityLoading());

    final result = await _adminRepo.editDoctorAvailability(
      doctorId: doctorId,
      availability: availability,
    );

    result.fold(
      (l) => emit(AvailabilityFailure(errorMessage: l.errorMessage)),
      (r) => emit(AvailabilitySuccess(doctorAvailabilityModel: availability)),
    );
  }
}
