import 'package:doctor_hunt/app/core/extensions/date_time_exensions.dart';
import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/shared/models/doctor_availability_model.dart';
import 'package:doctor_hunt/app/shared/widgets/shadow_card.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';

class DoctorScheduleCard extends StatelessWidget {
  const DoctorScheduleCard({super.key, required this.availability});

  final DoctorAvailabilityModel availability;

  static const _weekDays = [
    ('Monday', 'Mon'),
    ('Tuesday', 'Tue'),
    ('Wednesday', 'Wed'),
    ('Thursday', 'Thu'),
    ('Friday', 'Fri'),
    ('Saturday', 'Sat'),
    ('Sunday', 'Sun'),
  ];

  String _formatTo12Hour(String time24) {
    final time = time24.toTimeOfDay();
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final formattedHour = hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$formattedHour:$minute $period';
  }

  String _workingDaysSummary() {
    final enabled = _weekDays
        .where((day) => availability.workingDays.contains(day.$1))
        .map((day) => day.$2)
        .toList();
    if (enabled.isEmpty) return '0 ${t.daysEnabled}';
    if (enabled.length == 1) return enabled.first;
    return '${enabled.first} - ${enabled.last}';
  }

  @override
  Widget build(BuildContext context) {
    return ShadowCard(
      horizontalPadding: 16,
      verticalPadding: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: AppColors.itemsBackground,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.event_available_rounded,
                  size: 20,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.scheduleAndAvailability, style: context.bold16),
                    const SizedBox(height: 2),
                    Text(
                      t.weeklyWorkingDaysAndHours,
                      style: context.regular12Secondary,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(t.workingDays, style: context.regular12Secondary),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.itemsBackground,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _workingDaysSummary(),
                  style: context.semiBold11Primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (int i = 0; i < _weekDays.length; i++) ...[
                Expanded(
                  child: _DayChip(
                    label: _weekDays[i].$2,
                    isEnabled: availability.workingDays.contains(
                      _weekDays[i].$1,
                    ),
                  ),
                ),
                if (i < _weekDays.length - 1) const SizedBox(width: 6),
              ],
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.mainBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.access_time_rounded,
                  size: 18,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 8),
                Text('${t.from} ', style: context.regular12Secondary),
                Text(
                  _formatTo12Hour(availability.startTime),
                  style: context.semiBold12,
                ),
                Text('  —  ', style: context.regular12Secondary),
                Text('${t.to} ', style: context.regular12Secondary),
                Text(
                  _formatTo12Hour(availability.endTime),
                  style: context.semiBold12,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DayChip extends StatelessWidget {
  const _DayChip({required this.label, required this.isEnabled});

  final String label;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isEnabled ? AppColors.primary : AppColors.mainBackground,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: isEnabled ? context.semiBold12White : context.medium12Secondary,
      ),
    );
  }
}
