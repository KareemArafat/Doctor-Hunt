import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateOption {
  final DateTime date;
  final int availableSlots;

  const DateOption({required this.date, required this.availableSlots});
}

class DateSelectorSection extends StatelessWidget {
  const DateSelectorSection({
    super.key,
    required this.dates,
    required this.selectedDate,
    required this.onDateSelected,
  });

  final List<DateOption> dates;
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  String _formatDateLabel(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);
    final diff = target.difference(today).inDays;

    if (diff == 0) return 'Today, ${DateFormat('dd').format(date)}';
    if (diff == 1) return 'Tom, ${DateFormat('dd MMM').format(date)}';
    return DateFormat('EEE, dd MMM').format(date);
  }

  @override
  Widget build(BuildContext context) {
    final monthLabel = DateFormat('MMM yyyy').format(selectedDate);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(t.chooseDate, style: context.bold16),
            Row(
              children: [
                Text(monthLabel, style: context.semiBold12Primary),
                const Icon(
                  Icons.arrow_drop_down_rounded,
                  color: AppColors.primary,
                  size: 20,
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 68,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: dates.length,
            separatorBuilder: (context, index) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final option = dates[index];
              final isDisabled = option.availableSlots == 0;
              final isSelected =
                  option.date.year == selectedDate.year &&
                  option.date.month == selectedDate.month &&
                  option.date.day == selectedDate.day;

              return GestureDetector(
                onTap: isDisabled ? null : () => onDateSelected(option.date),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 112,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary
                        : isDisabled
                        ? AppColors.mainBackground
                        : AppColors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: isSelected || isDisabled
                        ? null
                        : Border.all(color: AppColors.cardBorder),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _formatDateLabel(option.date),
                        style: isSelected
                            ? context.semiBold12White
                            : isDisabled
                            ? context.medium12Secondary
                            : context.semiBold12,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        isDisabled
                            ? t.noSlots
                            : '${option.availableSlots} ${t.slots}',
                        style: isSelected
                            ? context.regular11White
                            : isDisabled
                            ? context.regular11Secondary
                            : context.medium11Primary,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
