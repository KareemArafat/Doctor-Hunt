import 'package:doctor_hunt/app/core/extensions/custom_snack_bar.dart';
import 'package:doctor_hunt/app/core/extensions/date_time_exensions.dart';
import 'package:doctor_hunt/app/core/widgets/custom_app_bar.dart';
import 'package:doctor_hunt/app/core/widgets/custom_button.dart';
import 'package:doctor_hunt/app/core/widgets/custom_loading_widget.dart';
import 'package:doctor_hunt/app/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/controllers/all_doctors_cubit/all_doctors_cubit.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/controllers/create_doctor_cubit/create_doctor_cubit.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/widgets/working_days_section.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/widgets/working_hours_section.dart';
import 'package:doctor_hunt/app/shared/functions/upload_image.dart';
import 'package:doctor_hunt/app/shared/models/doctor_availability_model.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CreateAvailabilityPage extends StatefulWidget {
  const CreateAvailabilityPage({
    super.key,
    required this.name,
    required this.specialty,
    required this.consultationFee,
    this.photo,
  });

  final String name;
  final String specialty;
  final int consultationFee;
  final String? photo;

  @override
  State<CreateAvailabilityPage> createState() => _CreateAvailabilityPageState();
}

class _CreateAvailabilityPageState extends State<CreateAvailabilityPage> {
  List<String> _workingDays = [];
  TimeOfDay _startTime = const TimeOfDay(hour: 9, minute: 0);
  TimeOfDay _endTime = const TimeOfDay(hour: 17, minute: 0);
  int _slotDuration = 30;
  bool photoMissing = false;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppBar(title: t.doctorAvailability),
            const SizedBox(height: 24),
            WorkingDaysSection(onChanged: (days) => _workingDays = days),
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
            BlocConsumer<CreateDoctorCubit, CreateDoctorState>(
              listener: (context, state) async {
                if (state is CreateDoctorSuccess) {
                  final allDoctorsCubit = context.read<AllDoctorsCubit>();
                  context.showCustomSnackBar(
                    message: photoMissing
                        ? 'Doctor added, but the photo was not updated. Please pick it again.'
                        : t.doctorAddedSuccessfully,
                    status: photoMissing
                        ? SnackBarStatus.warning
                        : SnackBarStatus.success,
                  );
                  await allDoctorsCubit.getAllDoctors();
                  if (!mounted) return;
                  context.pop();
                  context.pop();
                } else if (state is CreateDoctorFailure) {
                  context.showCustomSnackBar(message: state.errorMessage);
                }
              },
              builder: (context, state) {
                return CustomButton(
                  onPressed: state is CreateDoctorLoading
                      ? () {}
                      : () async {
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
                          final cubit = context.read<CreateDoctorCubit>();
                          final photo = widget.photo;
                          final photoFound = await imageExists(photo);
                          photoMissing = !photoFound;
                          cubit.createDoctor(
                            doctorModel: DoctorModel(
                              name: widget.name,
                              specialty: widget.specialty,
                              photo: photoFound ? photo : null,
                              consultationFee: widget.consultationFee,
                              availability: DoctorAvailabilityModel(
                                workingDays: _workingDays,
                                startTime: _startTime.to24HourString(),
                                endTime: _endTime.to24HourString(),
                                slotDuration: _slotDuration,
                              ),
                            ),
                          );
                        },
                  child: state is CreateDoctorLoading
                      ? const CustomLoadingWidget(size: -2)
                      : Text(t.createDoctor, style: context.semiBold16White),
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
