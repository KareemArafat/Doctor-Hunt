import 'package:doctor_hunt/app/core/utils/get_it.dart';
import 'package:doctor_hunt/app/features/appointments/data/models/appointment_model.dart';
import 'package:doctor_hunt/app/features/appointments/data/repo/appointments_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'patient_appointments_state.dart';

final ValueNotifier<int> appointmentsRevision = ValueNotifier<int>(0);

class PatientAppointmentsCubit extends Cubit<PatientAppointmentsState> {
  PatientAppointmentsCubit() : super(PatientAppointmentsInitial()) {
    appointmentsRevision.addListener(_reload);
  }

  final AppointmentsRepo _appointmentsRepo = getIt<AppointmentsRepo>();
  List<AppointmentModel> _appointments = [];
  final Set<String> _loadingIds = {};
  String? _patientId;

  void _reload() {
    final patientId = _patientId;
    if (patientId == null) return;
    getPatientAppointments(patientId: patientId);
  }

  @override
  Future<void> close() {
    appointmentsRevision.removeListener(_reload);
    return super.close();
  }

  Future<void> getPatientAppointments({required String patientId}) async {
    _patientId = patientId;
    if (state is PatientAppointmentsLoading) return;
    emit(PatientAppointmentsLoading());
    final result = await _appointmentsRepo.getPatientAppointments(
      patientId: patientId,
    );
    result.fold(
      (l) => emit(PatientAppointmentsFailure(errorMessage: l.errorMessage)),
      (r) {
        _appointments = r;
        emit(
          PatientAppointmentsSuccess(
            appointments: _appointments,
            loadingAppointmentIds: Set.from(_loadingIds),
          ),
        );
      },
    );
  }

  Future<void> cancelAppointment({required String appointmentId}) async {
    if (_loadingIds.contains(appointmentId)) return;
    _loadingIds.add(appointmentId);
    emit(
      PatientAppointmentsSuccess(
        appointments: _appointments,
        loadingAppointmentIds: Set.from(_loadingIds),
      ),
    );

    final result = await _appointmentsRepo.cancelAppointment(
      appointmentId: appointmentId,
    );
    _loadingIds.remove(appointmentId);

    result.fold(
      (l) {
        emit(PatientAppointmentsFailure(errorMessage: l.errorMessage));
        emit(
          PatientAppointmentsSuccess(
            appointments: _appointments,
            loadingAppointmentIds: Set.from(_loadingIds),
          ),
        );
      },
      (_) {
        _appointments = _appointments
            .map(
              (e) => e.id == appointmentId
                  ? e.copyWith(status: AppointmentStatus.cancelled)
                  : e,
            )
            .toList();
        emit(
          PatientAppointmentsSuccess(
            appointments: _appointments,
            loadingAppointmentIds: Set.from(_loadingIds),
          ),
        );
      },
    );
  }

  Future<void> deleteAppointment({required String appointmentId}) async {
    if (_loadingIds.contains(appointmentId)) return;
    _loadingIds.add(appointmentId);
    emit(
      PatientAppointmentsSuccess(
        appointments: _appointments,
        loadingAppointmentIds: Set.from(_loadingIds),
      ),
    );

    final result = await _appointmentsRepo.deleteAppointment(
      appointmentId: appointmentId,
    );
    _loadingIds.remove(appointmentId);

    result.fold(
      (l) {
        emit(PatientAppointmentsFailure(errorMessage: l.errorMessage));
        emit(
          PatientAppointmentsSuccess(
            appointments: _appointments,
            loadingAppointmentIds: Set.from(_loadingIds),
          ),
        );
      },
      (_) {
        _appointments = _appointments
            .where((e) => e.id != appointmentId)
            .toList();
        emit(
          PatientAppointmentsSuccess(
            appointments: _appointments,
            loadingAppointmentIds: Set.from(_loadingIds),
          ),
        );
      },
    );
  }
}
