import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/features/appointments/data/models/appointment_model.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';

class AppointmentStatusTabs extends StatelessWidget {
  const AppointmentStatusTabs({
    super.key,
    required this.selectedStatus,
    required this.onChanged,
  });

  final AppointmentStatus selectedStatus;
  final ValueChanged<AppointmentStatus> onChanged;

  String _labelFor(AppointmentStatus status) {
    return switch (status) {
      AppointmentStatus.upcoming => t.upcoming,
      AppointmentStatus.completed => t.completed,
      AppointmentStatus.cancelled => t.cancelled,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (int i = 0; i < AppointmentStatus.values.length; i++) ...[
          Expanded(
            child: _StatusTabItem(
              label: _labelFor(AppointmentStatus.values[i]),
              isSelected: selectedStatus == AppointmentStatus.values[i],
              onTap: () => onChanged(AppointmentStatus.values[i]),
            ),
          ),
          if (i < AppointmentStatus.values.length - 1)
            const SizedBox(width: 10),
        ],
      ],
    );
  }
}

class _StatusTabItem extends StatelessWidget {
  const _StatusTabItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.itemsBackground,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: isSelected ? context.semiBold12White : context.medium12Primary,
        ),
      ),
    );
  }
}
