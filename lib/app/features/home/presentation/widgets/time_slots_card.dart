import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/shared/widgets/shadow_card.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';

class TimeSlotItem {
  final String label;
  final bool isBooked;

  const TimeSlotItem({required this.label, this.isBooked = false});
}

class TimeSlotsCard extends StatelessWidget {
  const TimeSlotsCard({
    super.key,
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.dateLabel,
    required this.slots,
    required this.selectedSlot,
    required this.onSlotSelected,
  });

  final String title;
  final IconData icon;
  final Color iconColor;
  final String dateLabel;
  final List<TimeSlotItem> slots;
  final String? selectedSlot;
  final ValueChanged<String> onSlotSelected;

  @override
  Widget build(BuildContext context) {
    final availableCount = slots.where((s) => !s.isBooked).length;

    return ShadowCard(
      horizontalPadding: 14,
      verticalPadding: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 28,
                width: 28,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 16, color: iconColor),
              ),
              const SizedBox(width: 8),
              Text(
                '$title ($availableCount ${t.available})',
                style: context.bold14,
              ),
              const Spacer(),
              Text(dateLabel, style: context.regular12Secondary),
            ],
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, constraints) {
              const spacing = 10.0;
              final itemWidth = (constraints.maxWidth - (spacing * 2)) / 3;
              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: slots.map((slot) {
                  final isSelected = selectedSlot == slot.label;
                  return GestureDetector(
                    onTap: slot.isBooked
                        ? null
                        : () => onSlotSelected(slot.label),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      width: itemWidth,
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: slot.isBooked
                            ? AppColors.mainBackground
                            : isSelected
                            ? AppColors.primary
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: slot.isBooked || isSelected
                            ? null
                            : Border.all(color: AppColors.cardBorder),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: AppColors.primary.withValues(
                                    alpha: 0.25,
                                  ),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ]
                            : null,
                      ),
                      child: Text(
                        slot.label,
                        style: slot.isBooked
                            ? context.regular12Secondary.copyWith(
                                decoration: TextDecoration.lineThrough,
                              )
                            : isSelected
                            ? context.semiBold12White
                            : context.medium12,
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
