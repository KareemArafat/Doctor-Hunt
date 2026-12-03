import 'package:doctor_hunt/app/features/admin_doctors/presentation/widgets/slot_duration_field.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/widgets/time_picker_field.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';

class WorkingHoursSection extends StatelessWidget {
  const WorkingHoursSection({
    super.key,
    this.initialStartTime,
    this.initialEndTime,
    this.initialSlotDuration,
    required this.onStartTimeChanged,
    required this.onEndTimeChanged,
    required this.onSlotDurationChanged,
  });

  final TimeOfDay? initialStartTime;
  final TimeOfDay? initialEndTime;
  final int? initialSlotDuration;
  final ValueChanged<TimeOfDay> onStartTimeChanged;
  final ValueChanged<TimeOfDay> onEndTimeChanged;
  final ValueChanged<int> onSlotDurationChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(t.workingHours, style: context.bold16),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: TimePickerField(
                isStart: true,
                initialTime: initialStartTime,
                onTimeChanged: onStartTimeChanged,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TimePickerField(
                isStart: false,
                initialTime: initialEndTime,
                onTimeChanged: onEndTimeChanged,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(t.slotDuration.toUpperCase(), style: context.medium11Secondary),
        const SizedBox(height: 8),
        SlotDurationField(
          initialDuration: initialSlotDuration,
          onDurationChanged: onSlotDurationChanged,
        ),
      ],
    );
  }
}
