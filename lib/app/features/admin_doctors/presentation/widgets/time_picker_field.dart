import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';

class TimePickerField extends StatefulWidget {
  const TimePickerField({
    super.key,
    required this.isStart,
    this.initialTime,
    required this.onTimeChanged,
  });

  final bool isStart;
  final TimeOfDay? initialTime;
  final ValueChanged<TimeOfDay> onTimeChanged;

  @override
  State<TimePickerField> createState() => _TimePickerFieldState();
}

class _TimePickerFieldState extends State<TimePickerField> {
  late TimeOfDay _selectedTime;

  @override
  void initState() {
    super.initState();
    _selectedTime =
        widget.initialTime ??
        (widget.isStart
            ? const TimeOfDay(hour: 9, minute: 0)
            : const TimeOfDay(hour: 17, minute: 0));
  }

  Future<void> _pickTime() async {
    final isLandscape =
        MediaQuery.orientationOf(context) == Orientation.landscape;
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      initialEntryMode: isLandscape
          ? TimePickerEntryMode.inputOnly
          : TimePickerEntryMode.dialOnly,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            textSelectionTheme: TextSelectionThemeData(
              cursorColor: Colors.white,
              selectionHandleColor: AppColors.itemsBackground,
            ),
            colorScheme: Theme.of(context).colorScheme
                .copyWith(primary: AppColors.primary),
            timePickerTheme: TimePickerThemeData(
              backgroundColor: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              hourMinuteShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: AppColors.primary, width: 1.5),
              ),
              hourMinuteColor: WidgetStateColor.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? AppColors.primary
                    : AppColors.itemsBackground,
              ),
              hourMinuteTextColor: WidgetStateColor.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? Colors.white
                    : AppColors.black,
              ),
              hourMinuteTextStyle: context.bold28,
              dayPeriodShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              dayPeriodBorderSide: BorderSide(
                color: AppColors.primary,
                width: 1,
              ),
              dayPeriodColor: WidgetStateColor.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? AppColors.primary
                    : AppColors.itemsBackground,
              ),
              dayPeriodTextColor: WidgetStateColor.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? Colors.white
                    : AppColors.primary,
              ),
              dialBackgroundColor: AppColors.itemsBackground,
              dialHandColor: AppColors.primary,
              dialTextColor: WidgetStateColor.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? Colors.white
                    : AppColors.black,
              ),
              dialTextStyle: context.semiBold16,
              helpTextStyle: context.bold14Primary,
              entryModeIconColor: AppColors.primary,
              cancelButtonStyle: TextButton.styleFrom(
                foregroundColor: AppColors.errorItems,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: context.bold14,
              ),
              confirmButtonStyle: TextButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: context.bold14,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() => _selectedTime = picked);
      widget.onTimeChanged(picked);
    }
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          (widget.isStart ? t.startTime : t.endTime).toUpperCase(),
          style: context.medium11Secondary,
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: _pickTime,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.access_time_rounded,
                  size: 18,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 8),
                Text(_formatTime(_selectedTime), style: context.medium14),
                const Spacer(),
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColors.secondary,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
