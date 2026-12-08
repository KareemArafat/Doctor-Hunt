import 'package:doctor_hunt/app/core/extensions/custom_snack_bar.dart';
import 'package:doctor_hunt/app/core/extensions/date_time_exensions.dart';
import 'package:doctor_hunt/app/core/widgets/custom_app_bar.dart';
import 'package:doctor_hunt/app/core/widgets/custom_button.dart';
import 'package:doctor_hunt/app/core/widgets/custom_loading_widget.dart';
import 'package:doctor_hunt/app/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/controllers/all_doctors_cubit/all_doctors_cubit.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/controllers/availability_cubit/availability_cubit.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/widgets/working_days_section.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/widgets/working_hours_section.dart';
import 'package:doctor_hunt/app/shared/models/doctor_availability_model.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';
import 'package:doctor_hunt/app/shared/widgets/doctor_status.dart';
import 'package:doctor_hunt/app/shared/widgets/photo_view.dart';
import 'package:doctor_hunt/app/shared/widgets/shadow_card.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ManageAvailabilityPage extends StatefulWidget {
  const ManageAvailabilityPage({super.key, required this.doctorModel});
  final DoctorModel doctorModel;

  @override
  State<ManageAvailabilityPage> createState() => _ManageAvailabilityPageState();
}

class _ManageAvailabilityPageState extends State<ManageAvailabilityPage> {
  late List<String> _workingDays;
  late TimeOfDay _startTime;
  late TimeOfDay _endTime;
  late int _slotDuration;

  @override
  void initState() {
    super.initState();
    final availability = widget.doctorModel.availability;
    _workingDays = List<String>.from(availability.workingDays);
    _startTime = availability.startTime.toTimeOfDay();
    _endTime = availability.endTime.toTimeOfDay();
    _slotDuration = availability.slotDuration;
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomAppBar(title: t.doctorAvailability),
            const SizedBox(height: 24),
            ShadowCard(
              horizontalPadding: 16,
              verticalPadding: 16,
              child: Row(
                children: [
                  PhotoView(
                    name: widget.doctorModel.name,
                    photo: widget.doctorModel.photo,
                    radius: 50,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(widget.doctorModel.name, style: context.bold16),
                        const SizedBox(height: 2),
                        Text(
                          widget.doctorModel.specialty,
                          style: context.regular12Secondary,
                        ),
                      ],
                    ),
                  ),
                  DoctorStatus(isActive: widget.doctorModel.isActive),
                ],
              ),
            ),
            const SizedBox(height: 28),
            WorkingDaysSection(
              initialDays: _workingDays,
              onChanged: (days) => _workingDays = days,
            ),
            const SizedBox(height: 28),
            WorkingHoursSection(
              initialStartTime: _startTime,
              initialEndTime: _endTime,
              initialSlotDuration: _slotDuration,
              onStartTimeChanged: (time) => _startTime = time,
              onEndTimeChanged: (time) => _endTime = time,
              onSlotDurationChanged: (duration) => _slotDuration = duration,
            ),
            const SizedBox(height: 40),
            BlocConsumer<AvailabilityCubit, AvailabilityState>(
              listener: (context, state) async {
                if (state is AvailabilitySuccess) {
                  final allDoctorsCubit = context.read<AllDoctorsCubit>();
                  final availability = state.doctorAvailabilityModel;
                  context.showCustomSnackBar(
                    message: t.saveAvailability,
                    status: SnackBarStatus.success,
                  );
                  await allDoctorsCubit.getAllDoctors();
                  if (!mounted) return;
                  context.pop(availability);
                } else if (state is AvailabilityFailure) {
                  context.showCustomSnackBar(message: state.errorMessage);
                }
              },
              builder: (context, state) {
                return CustomButton(
                  onPressed: state is AvailabilityLoading
                      ? () {}
                      : () {
                          if (_workingDays.isEmpty) {
                            context.showCustomSnackBar(
                              message: t.pleaseSelectWorkingDay,
                            );
                            return;
                          }
                          if (_endTime.hour * 60 + _endTime.minute <=
                              _startTime.hour * 60 + _startTime.minute) {
                            context.showCustomSnackBar(
                              message: t.invalidTimeRange,
                            );
                            return;
                          }
                          context
                              .read<AvailabilityCubit>()
                              .editAvailabilityDoctor(
                                doctorId: widget.doctorModel.id!,
                                availability: DoctorAvailabilityModel(
                                  workingDays: _workingDays,
                                  startTime: _startTime.to24HourString(),
                                  endTime: _endTime.to24HourString(),
                                  slotDuration: _slotDuration,
                                ),
                              );
                        },
                  child: state is AvailabilityLoading
                      ? const CustomLoadingWidget(size: -2)
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.check, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              t.saveAvailability,
                              style: context.semiBold16White,
                            ),
                          ],
                        ),
                );
              },
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
