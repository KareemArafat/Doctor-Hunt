import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/features/appointments/data/models/appointment_model.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';

class AppointmentStatusBadge extends StatelessWidget {
  const AppointmentStatusBadge({super.key, required this.status});

  final AppointmentStatus status;

  @override
  Widget build(BuildContext context) {
    final isCancelled = status == AppointmentStatus.cancelled;
    final label = switch (status) {
      AppointmentStatus.upcoming => t.upcoming,
      AppointmentStatus.completed => t.completed,
      AppointmentStatus.cancelled => t.cancelled,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isCancelled
            ? AppColors.errorItemsBackground
            : AppColors.itemsBackground,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.circle,
            size: 7,
            color: isCancelled ? AppColors.errorItems : AppColors.primary,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: isCancelled
                ? context.bold10ErrorItems
                : context.bold10Primary,
          ),
        ],
      ),
    );
  }
}
