import 'package:doctor_hunt/app/core/utils/get_it.dart';
import 'package:doctor_hunt/app/features/appointments/data/models/appointment_model.dart';
import 'package:doctor_hunt/app/features/appointments/data/repo/appointments_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'book_appointment_state.dart';

class BookAppointmentCubit extends Cubit<BookAppointmentState> {
  BookAppointmentCubit() : super(BookAppointmentInitial());

  final AppointmentsRepo _appointmentsRepo = getIt<AppointmentsRepo>();
  Map<String, List<String>> bookedSlotsByDate = {};

  Future<void> loadBookedSlots({required String doctorId}) async {
    if (state is BookedSlotsLoading) return;
    emit(BookedSlotsLoading());
    final result = await _appointmentsRepo.getBookedSlotsByDoctor(
      doctorId: doctorId,
    );
    result.fold(
      (l) => emit(BookedSlotsFailure(errorMessage: l.errorMessage)),
      (r) {
        bookedSlotsByDate = r;
        emit(BookedSlotsLoaded(bookedSlotsByDate: r));
      },
    );
  }

  Future<void> bookAppointment({required AppointmentModel appointment}) async {
    if (state is BookAppointmentLoading) return;
    emit(BookAppointmentLoading());
    final result = await _appointmentsRepo.bookAppointment(
      appointment: appointment,
    );
    result.fold(
      (l) => emit(BookAppointmentFailure(errorMessage: l.errorMessage)),
      (r) {
        bookedSlotsByDate.putIfAbsent(r.date, () => []).add(r.time);
        emit(BookAppointmentSuccess(appointment: r));
      },
    );
  }

  Future<void> updateAppointmentDate({
    required String appointmentId,
    required String doctorId,
    required String date,
    required String time,
  }) async {
    if (state is BookAppointmentLoading) return;
    emit(BookAppointmentLoading());
    final result = await _appointmentsRepo.updateAppointmentDate(
      appointmentId: appointmentId,
      doctorId: doctorId,
      date: date,
      time: time,
    );
    result.fold(
      (l) => emit(BookAppointmentFailure(errorMessage: l.errorMessage)),
      (_) => emit(UpdateAppointmentSuccess()),
    );
  }
}
