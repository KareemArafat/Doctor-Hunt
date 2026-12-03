import 'package:doctor_hunt/app/core/extensions/custom_snack_bar.dart';
import 'package:doctor_hunt/app/core/widgets/custom_app_bar.dart';
import 'package:doctor_hunt/app/core/widgets/custom_button.dart';
import 'package:doctor_hunt/app/core/widgets/custom_loading_widget.dart';
import 'package:doctor_hunt/app/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/controllers/all_doctors_cubit/all_doctors_cubit.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/controllers/create_doctor_cubit/create_doctor_cubit.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/widgets/working_days_section.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/widgets/working_hours_section.dart';
import 'package:doctor_hunt/app/shared/models/doctor_availability_model.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CreateDoctorAvailabilityPage extends StatefulWidget {
  const CreateDoctorAvailabilityPage({
    super.key,
    required this.name,
    required this.specialty,
    required this.consultationFee,
  });

  final String name;
  final String specialty;
  final int consultationFee;

  @override
  State<CreateDoctorAvailabilityPage> createState() =>
      _CreateDoctorAvailabilityPageState();
}

class _CreateDoctorAvailabilityPageState
    extends State<CreateDoctorAvailabilityPage> {
  List<String> _workingDays = [];
  TimeOfDay _startTime = const TimeOfDay(hour: 9, minute: 0);
  TimeOfDay _endTime = const TimeOfDay(hour: 17, minute: 0);
  int _slotDuration = 30;

  String _formatTime(TimeOfDay time) {
    return '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}';
  }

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
                  context.pop();
                  context.pop();
                  context.showCustomSnackBar(
                    message: t.doctorAddedSuccessfully,
                    status: SnackBarStatus.success,
                  );
                  await allDoctorsCubit.getAllDoctors();
                } else if (state is CreateDoctorFailure) {
                  context.showCustomSnackBar(message: state.errorMessage);
                }
              },
              builder: (context, state) {
                return CustomButton(
                  onPressed: () {
                    context.read<CreateDoctorCubit>().createDoctor(
                      doctorModel: DoctorModel(
                        name: widget.name,
                        specialty: widget.specialty,
                        consultationFee: widget.consultationFee,
                        availability: DoctorAvailabilityModel(
                          workingDays: _workingDays,
                          startTime: _formatTime(_startTime),
                          endTime: _formatTime(_endTime),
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
