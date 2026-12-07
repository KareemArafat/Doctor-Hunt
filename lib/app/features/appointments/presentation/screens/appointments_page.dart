import 'package:doctor_hunt/app/core/extensions/custom_snack_bar.dart';
import 'package:doctor_hunt/app/core/router/app_router.dart';
import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/widgets/custom_error_widget.dart';
import 'package:doctor_hunt/app/core/widgets/custom_loading_widget.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/controllers/all_doctors_cubit/all_doctors_cubit.dart';
import 'package:doctor_hunt/app/features/appointments/data/models/appointment_model.dart';
import 'package:doctor_hunt/app/features/appointments/presentation/controllers/patient_appointments_cubit/patient_appointments_cubit.dart';
import 'package:doctor_hunt/app/features/appointments/presentation/widgets/appointmens_status_tabs.dart';
import 'package:doctor_hunt/app/features/appointments/presentation/widgets/appointments_card.dart';
import 'package:doctor_hunt/app/features/home/presentation/screens/select_date_page.dart';
import 'package:doctor_hunt/app/shared/controller/user_model_cubit/user_model_cubit.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppointmentsPage extends StatefulWidget {
  const AppointmentsPage({super.key});

  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}

class _AppointmentsPageState extends State<AppointmentsPage> {
  final ValueNotifier<AppointmentStatus> _selectedStatus = ValueNotifier(
    AppointmentStatus.upcoming,
  );

  @override
  void dispose() {
    _selectedStatus.dispose();
    super.dispose();
  }

  DoctorModel? _findDoctor(BuildContext context, String doctorId) {
    final doctorsState = context.read<AllDoctorsCubit>().state;
    if (doctorsState is AllDoctorsSuccess) {
      for (final doctor in doctorsState.doctorsList) {
        if (doctor.id == doctorId) return doctor;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final patientId = context.read<UserModelCubit>().userModel.id;

    return BlocProvider(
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
                            listener: (context, state) {
                              if (state is PatientAppointmentsFailure) {
                                context.showCustomSnackBar(
                                  message: state.errorMessage,
                                );
                              }
                            },
                            builder: (context, state) {
                              if (state is PatientAppointmentsLoading) {
                                return const Center(
                                  child: CustomLoadingWidget(
                                    size: 0,
                                    color: AppColors.primary,
                                  ),
                                );
                              }
                              if (state is PatientAppointmentsFailure) {
                                return Center(
                                  child: CustomErrorWidget(
                                    message: state.errorMessage,
                                  ),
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
                                return Center(
                                  child: Text(
                                    t.noAppointmentsFound,
                                    style: context.regular14Secondary,
                                  ),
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
                                      final doctor = _findDoctor(
                                        context,
                                        appointment.doctorId,
                                      );
                                      if (doctor != null) {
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
                                      }
                                    },
                                    onCancel: () {
                                      if (appointment.id != null) {
                                        context
                                            .read<PatientAppointmentsCubit>()
                                            .cancelAppointment(
                                              appointmentId: appointment.id!,
                                            );
                                      }
                                    },
                                    onDelete: () {
                                      if (appointment.id != null) {
                                        context
                                            .read<PatientAppointmentsCubit>()
                                            .deleteAppointment(
                                              appointmentId: appointment.id!,
                                            );
                                      }
                                    },
                                    onViewDoctorDetails: () {
                                      final doctor = _findDoctor(
                                        context,
                                        appointment.doctorId,
                                      );
                                      if (doctor != null) {
                                        PatientDoctorDetailsRoute(
                                          $extra: doctor,
                                        ).push(context);
                                      }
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
  }
}
