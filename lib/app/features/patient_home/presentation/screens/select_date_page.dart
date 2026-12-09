import 'package:doctor_hunt/app/core/extensions/custom_snack_bar.dart';
import 'package:doctor_hunt/app/core/extensions/date_time_exensions.dart';
import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/widgets/custom_app_bar.dart';
import 'package:doctor_hunt/app/core/widgets/custom_button.dart';
import 'package:doctor_hunt/app/core/widgets/custom_loading_widget.dart';
import 'package:doctor_hunt/app/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/app/features/appointments/data/models/appointment_model.dart';
import 'package:doctor_hunt/app/features/appointments/presentation/controllers/book_appointment_cubit/book_appointment_cubit.dart';
import 'package:doctor_hunt/app/features/appointments/presentation/controllers/patient_appointments_cubit/patient_appointments_cubit.dart';
import 'package:doctor_hunt/app/features/patient_home/presentation/widgets/date_selector_section.dart';
import 'package:doctor_hunt/app/features/patient_home/presentation/widgets/time_slots_card.dart';
import 'package:doctor_hunt/app/shared/controllers/user_model_cubit/user_model_cubit.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';
import 'package:doctor_hunt/app/shared/widgets/photo_view.dart';
import 'package:doctor_hunt/app/shared/widgets/shadow_card.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:doctor_hunt/app/core/widgets/app_loading.dart';

class SelectDateArgs {
  const SelectDateArgs({required this.doctorModel, this.existingAppointment});

  final DoctorModel doctorModel;
  final AppointmentModel? existingAppointment;
}

class SelectDatePage extends StatefulWidget {
  const SelectDatePage({
    super.key,
    required this.doctorModel,
    this.existingAppointment,
  });

  final DoctorModel doctorModel;
  final AppointmentModel? existingAppointment;

  @override
  State<SelectDatePage> createState() => _SelectDatePageState();
}

class _SelectDatePageState extends State<SelectDatePage> {
  late DateTime _selectedDate;
  String? _selectedSlot;
  late final List<String> _allSlotLabels;

  bool _appliedBookedSlots = false;

  @override
  void initState() {
    super.initState();
    _allSlotLabels = _generateSlotLabels();
    final existing = widget.existingAppointment;
    if (existing != null) {
      _selectedDate = DateTime.tryParse(existing.date) ?? _findInitialDate({});
      _selectedSlot = existing.time;
    } else {
      _selectedDate = _findInitialDate({});
    }
  }

  List<String> _generateSlotLabels() {
    final availability = widget.doctorModel.availability;
    final start = availability.startTime.toTimeOfDay();
    final end = availability.endTime.toTimeOfDay();
    final step = availability.slotDuration > 0 ? availability.slotDuration : 30;

    int currentMinutes = start.hour * 60 + start.minute;
    final endMinutes = end.hour * 60 + end.minute;
    final labels = <String>[];

    while (currentMinutes < endMinutes) {
      final hour = currentMinutes ~/ 60;
      final minute = currentMinutes % 60;
      labels.add(_format12Hour(TimeOfDay(hour: hour, minute: minute)));
      currentMinutes += step;
    }
    return labels;
  }

  String _format12Hour(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '${hour.toString().padLeft(2, '0')}:$minute $period';
  }

  String _dateKey(DateTime date) => DateFormat('yyyy-MM-dd').format(date);

  DateTime _findInitialDate(Map<String, List<String>> bookedByDate) {
    final options = _buildDateOptions(bookedByDate);
    return options
        .firstWhere((d) => d.availableSlots > 0, orElse: () => options.first)
        .date;
  }

  List<String> _slotLabelsForDate(DateTime date) {
    final now = DateTime.now();
    final isToday =
        date.year == now.year && date.month == now.month && date.day == now.day;
    if (!isToday) return _allSlotLabels;

    final nowMinutes = now.hour * 60 + now.minute;
    return _allSlotLabels.where((label) {
      final time = DateFormat('hh:mm a').parse(label);
      return time.hour * 60 + time.minute > nowMinutes;
    }).toList();
  }

  List<DateOption> _buildDateOptions(Map<String, List<String>> bookedByDate) {
    final now = DateTime.now();
    final workingDays = widget.doctorModel.availability.workingDays;

    return List.generate(14, (index) {
      final date = DateTime(now.year, now.month, now.day + index);
      final dayName = DateFormat('EEEE').format(date);
      final isWorking = workingDays.contains(dayName);
      if (!isWorking) {
        return DateOption(date: date, availableSlots: 0);
      }
      final availableLabels = _slotLabelsForDate(date);
      final booked = bookedByDate[_dateKey(date)] ?? const <String>[];
      final bookedCount = availableLabels
          .where((label) => booked.contains(label))
          .length;
      final remaining = (availableLabels.length - bookedCount).clamp(
        0,
        availableLabels.length,
      );
      return DateOption(date: date, availableSlots: remaining);
    });
  }

  ({List<TimeSlotItem> morning, List<TimeSlotItem> afternoon}) _slotsForDate(
    DateTime date,
    Map<String, List<String>> bookedByDate,
  ) {
    final booked = bookedByDate[_dateKey(date)] ?? const [];
    final morning = <TimeSlotItem>[];
    final afternoon = <TimeSlotItem>[];

    for (final label in _slotLabelsForDate(date)) {
      final isBooked = booked.contains(label);
      final item = TimeSlotItem(label: label, isBooked: isBooked);
      if (label.endsWith('AM')) {
        morning.add(item);
      } else {
        afternoon.add(item);
      }
    }
    return (morning: morning, afternoon: afternoon);
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: BlocConsumer<BookAppointmentCubit, BookAppointmentState>(
        listener: (context, state) {
          if (state is BookedSlotsLoaded) {
            if (widget.existingAppointment == null &&
                !_appliedBookedSlots &&
                _selectedSlot == null) {
              _appliedBookedSlots = true;
              final nextAvailable = _findInitialDate(state.bookedSlotsByDate);
              setState(() {
                _selectedDate = nextAvailable;
                _selectedSlot = null;
              });
            }
          } else if (state is BookedSlotsFailure) {
            context.showCustomSnackBar(message: state.errorMessage);
          } else if (state is BookAppointmentSuccess ||
              state is UpdateAppointmentSuccess) {
            context.showCustomSnackBar(
              message: t.appointmentBookedSuccessfully,
              status: SnackBarStatus.success,
            );
            if (state is BookAppointmentSuccess) {
              appointmentsRevision.value++;
            }
            context.pop(true);
          } else if (state is BookAppointmentFailure) {
            context.showCustomSnackBar(message: state.errorMessage);
          }
        },
        builder: (context, state) {
          final bookedByDate = context
              .read<BookAppointmentCubit>()
              .bookedSlotsByDate;
          final dateOptions = _buildDateOptions(bookedByDate);
          final slots = _slotsForDate(_selectedDate, bookedByDate);
          final dateLabel = DateFormat('EEE, dd MMM').format(_selectedDate);
          final isLoadingSlots = state is BookedSlotsLoading;

          return Column(
            children: [
              CustomAppBar(title: t.selectDate),
              const SizedBox(height: 20),
              Expanded(
                child: isLoadingSlots
                    ? const AppLoading()
                    : SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ShadowCard(
                              horizontalPadding: 14,
                              verticalPadding: 14,
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: PhotoView(
                                      name: widget.doctorModel.name,
                                      photo: widget.doctorModel.photo,
                                      radius: 50,
                                      isAvatar: false,
                                      backGroundColor:
                                          AppColors.itemsBackground,
                                      textStyle: context.bold16Primary,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          widget.doctorModel.name,
                                          style: context.bold16,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          widget.doctorModel.specialty,
                                          style: context.regular12Secondary,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    '\$${widget.doctorModel.consultationFee.toStringAsFixed(2)}',
                                    style: context.bold16Primary,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),
                            DateSelectorSection(
                              dates: dateOptions,
                              selectedDate: _selectedDate,
                              onDateSelected: (date) => setState(() {
                                _selectedDate = date;
                                _selectedSlot = null;
                              }),
                            ),
                            const SizedBox(height: 20),
                            if (slots.morning.isNotEmpty) ...[
                              TimeSlotsCard(
                                title: t.morning,
                                icon: Icons.wb_sunny_rounded,
                                iconColor: AppColors.rateStar,
                                dateLabel: dateLabel,
                                slots: slots.morning,
                                selectedSlot: _selectedSlot,
                                onSlotSelected: (slot) =>
                                    setState(() => _selectedSlot = slot),
                              ),
                              const SizedBox(height: 16),
                            ],
                            if (slots.afternoon.isNotEmpty)
                              TimeSlotsCard(
                                title: t.afternoon,
                                icon: Icons.wb_twilight_rounded,
                                iconColor: const Color(0xFFF59E0B),
                                dateLabel: dateLabel,
                                slots: slots.afternoon,
                                selectedSlot: _selectedSlot,
                                onSlotSelected: (slot) =>
                                    setState(() => _selectedSlot = slot),
                              ),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
              ),
              const SizedBox(height: 12),
              CustomButton(
                onPressed: state is BookAppointmentLoading || isLoadingSlots
                    ? () {}
                    : () {
                        if (_selectedSlot == null) {
                          context.showCustomSnackBar(
                            message: t.pleaseSelectTimeSlot,
                          );
                          return;
                        }
                        final existing = widget.existingAppointment;
                        if (existing != null && existing.id != null) {
                          context
                              .read<BookAppointmentCubit>()
                              .updateAppointmentDate(
                                appointmentId: existing.id!,
                                doctorId: widget.doctorModel.id ?? '',
                                date: _dateKey(_selectedDate),
                                time: _selectedSlot!,
                              );
                        } else {
                          final patient = context
                              .read<UserModelCubit>()
                              .userModel;
                          context.read<BookAppointmentCubit>().bookAppointment(
                            appointment: AppointmentModel(
                              doctorId: widget.doctorModel.id ?? '',
                              doctorName: widget.doctorModel.name,
                              doctorSpecialty: widget.doctorModel.specialty,
                              doctorPhoto: widget.doctorModel.photo,
                              consultationFee:
                                  widget.doctorModel.consultationFee,
                              patientId: patient.id,
                              date: _dateKey(_selectedDate),
                              time: _selectedSlot!,
                            ),
                          );
                        }
                      },
                child: state is BookAppointmentLoading
                    ? const CustomLoadingWidget(size: -2)
                    : Text(
                        t.confirmAppointment,
                        style: context.semiBold16White,
                      ),
              ),
              const SizedBox(height: 20),
            ],
          );
        },
      ),
    );
  }
}
