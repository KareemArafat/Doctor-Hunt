import 'package:doctor_hunt/app/core/extensions/custom_snack_bar.dart';
import 'package:doctor_hunt/app/core/router/app_router.dart';
import 'package:doctor_hunt/app/core/utils/get_it.dart';
import 'package:doctor_hunt/app/core/widgets/empty_state_widget.dart';
import 'package:doctor_hunt/app/features/appointments/data/models/appointment_model.dart';
import 'package:doctor_hunt/app/features/appointments/presentation/controllers/patient_appointments_cubit/patient_appointments_cubit.dart';
import 'package:doctor_hunt/app/features/appointments/presentation/widgets/appointmens_status_tabs.dart';
import 'package:doctor_hunt/app/features/appointments/presentation/widgets/appointments_card.dart';
import 'package:doctor_hunt/app/features/patient_home/data/repo/home_repo.dart';
import 'package:doctor_hunt/app/features/patient_home/presentation/screens/select_date_page.dart';
import 'package:doctor_hunt/app/shared/controllers/user_model_cubit/user_model_cubit.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:doctor_hunt/app/core/widgets/app_error.dart';
import 'package:doctor_hunt/app/core/widgets/app_loading.dart';

class AppointmentsPage extends StatefulWidget {
  const AppointmentsPage({super.key});

  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}

class _AppointmentsPageState extends State<AppointmentsPage> {
  final ValueNotifier<AppointmentStatus> _selectedStatus = ValueNotifier(
    AppointmentStatus.upcoming,
  );

  final Map<String, DoctorModel> _doctorsById = {};

  @override
  void dispose() {
    _selectedStatus.dispose();
    super.dispose();
  }

  Future<DoctorModel?> _findDoctor(String doctorId) async {
    final cached = _doctorsById[doctorId];
    if (cached != null) return cached;

    final result = await getIt<HomeRepo>().getDoctorById(doctorId: doctorId);
    final doctor = result.fold((_) => null, (r) => r);
    if (doctor != null) _doctorsById[doctorId] = doctor;
    return doctor;
  }

  void _showDoctorUnavailable() {
    context.showCustomSnackBar(message: t.doctorDetailsUnavailable);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserModelCubit, UserModelState>(
      builder: (context, userState) {
        final patientId = context.read<UserModelCubit>().userModel.id;
        if (patientId.isEmpty) return const AppLoading();

        return BlocProvider(
          key: ValueKey(patientId),
          create: (context) =>
              PatientAppointmentsCubit()
                ..getPatientAppointments(patientId: patientId),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(t.appointments, style: context.bold18),
              const SizedBox(height: 20),
              ValueListenableBuilder<AppointmentStatus>(
                valueListenable: _selectedStatus,
                builder: (context, status, _) {
                  return Expanded(
                    child: Column(
                      children: [
                        AppointmentStatusTabs(
                          selectedStatus: status,
                          onChanged: (newStatus) =>
                              _selectedStatus.value = newStatus,
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                          child:
                              BlocConsumer<
                                PatientAppointmentsCubit,
                                PatientAppointmentsState
                              >(
                                listenWhen: (previous, current) =>
                                    current is PatientAppointmentsFailure &&
                                    previous is PatientAppointmentsSuccess,
                                listener: (context, state) {
                                  if (state is PatientAppointmentsFailure) {
                                    context.showCustomSnackBar(
                                      message: state.errorMessage,
                                    );
                                  }
                                },
                                builder: (context, state) {
                                  if (state is PatientAppointmentsLoading) {
                                    return const AppLoading();
                                  }
                                  if (state is PatientAppointmentsFailure) {
                                    return AppError(
                                      message: state.errorMessage,
                                    );
                                  }
                                  final appointments =
                                      state is PatientAppointmentsSuccess
                                      ? state.appointments
                                      : <AppointmentModel>[];
                                  final filtered = appointments
                                      .where((item) => item.status == status)
                                      .toList();

                                  if (filtered.isEmpty) {
                                    return EmptyStateWidget(
                                      icon: Icons.event_busy_outlined,
                                      title: t.noAppointmentsFound,
                                    );
                                  }

                                  return ListView.separated(
                                    padding: const EdgeInsets.only(bottom: 100),
                                    itemCount: filtered.length,
                                    separatorBuilder: (context, index) =>
                                        const SizedBox(height: 14),
                                    itemBuilder: (context, index) {
                                      final appointment = filtered[index];
                                      final isLoading =
                                          state is PatientAppointmentsSuccess &&
                                          state.loadingAppointmentIds.contains(
                                            appointment.id,
                                          );
                                      return AppointmentCard(
                                        appointment: appointment,
                                        isLoading: isLoading,
                                        onEdit: () async {
                                          final doctor = await _findDoctor(
                                            appointment.doctorId,
                                          );
                                          if (!context.mounted) return;
                                          if (doctor == null) {
                                            _showDoctorUnavailable();
                                            return;
                                          }
                                          final cubit = context
                                              .read<PatientAppointmentsCubit>();
                                          final updated = await SelectDateRoute(
                                            $extra: SelectDateArgs(
                                              doctorModel: doctor,
                                              existingAppointment: appointment,
                                            ),
                                          ).push<bool>(context);
                                          if (updated == true) {
                                            await cubit.getPatientAppointments(
                                              patientId: patientId,
                                            );
                                          }
                                        },
                                        onCancel: () {
                                          if (appointment.id != null) {
                                            context
                                                .read<
                                                  PatientAppointmentsCubit
                                                >()
                                                .cancelAppointment(
                                                  appointmentId:
                                                      appointment.id!,
                                                );
                                          }
                                        },
                                        onDelete: () {
                                          if (appointment.id != null) {
                                            context
                                                .read<
                                                  PatientAppointmentsCubit
                                                >()
                                                .deleteAppointment(
                                                  appointmentId:
                                                      appointment.id!,
                                                );
                                          }
                                        },
                                        onViewDoctorDetails: () async {
                                          final doctor = await _findDoctor(
                                            appointment.doctorId,
                                          );
                                          if (!context.mounted) return;
                                          if (doctor == null) {
                                            _showDoctorUnavailable();
                                            return;
                                          }
                                          PatientDoctorDetailsRoute(
                                            $extra: doctor,
                                          ).push(context);
                                        },
                                      );
                                    },
                                  );
                                },
                              ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
