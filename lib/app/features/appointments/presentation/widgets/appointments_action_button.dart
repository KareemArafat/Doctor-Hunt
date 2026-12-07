import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/widgets/custom_button.dart';
import 'package:doctor_hunt/app/core/widgets/custom_loading_widget.dart';
import 'package:doctor_hunt/app/features/appointments/data/models/appointment_model.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';

class AppointmentsActionButton extends StatelessWidget {
  const AppointmentsActionButton({
    super.key,
    required this.appointmentStatus,
    this.isLoading = false,
    this.onEdit,
    this.onCancel,
    this.onDelete,
    this.onViewDoctorDetails,
  });

  final AppointmentStatus appointmentStatus;
  final bool isLoading;
  final VoidCallback? onEdit;
  final VoidCallback? onCancel;
  final VoidCallback? onDelete;
  final VoidCallback? onViewDoctorDetails;

  @override
  Widget build(BuildContext context) {
    switch (appointmentStatus) {
      case AppointmentStatus.upcoming:
        return Row(
          children: [
            Expanded(
              child: CustomButton(
                onPressed: isLoading ? () {} : onEdit,
                size: const Size(0, 40),
                backgroundColor: AppColors.white,
                withShadow: false,
                withBorder: true,
                borderColor: AppColors.primary,
                child: Text(t.edit, style: context.semiBold12Primary),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: CustomButton(
                onPressed: isLoading ? () {} : onCancel,
                size: const Size(0, 40),
                backgroundColor: AppColors.errorItemsBackground,
                withShadow: false,
                withBorder: true,
                borderColor: AppColors.errorItems.withValues(alpha: 0.35),
                child: isLoading
                    ? const CustomLoadingWidget(
                        size: -4,
                        color: AppColors.errorItems,
                      )
                    : Text(t.cancel, style: context.semiBold12ErrorItems),
              ),
            ),
          ],
        );
      case AppointmentStatus.completed:
        return CustomButton(
          onPressed: onViewDoctorDetails,
          size: const Size(double.infinity, 40),
          backgroundColor: AppColors.white,
          withShadow: false,
          withBorder: true,
          borderColor: AppColors.primary,
          child: Text(t.viewDoctorDetails, style: context.semiBold12Primary),
        );
      case AppointmentStatus.cancelled:
        return Row(
          children: [
            Expanded(
              child: CustomButton(
                onPressed: isLoading ? () {} : onViewDoctorDetails,
                size: const Size(0, 40),
                backgroundColor: AppColors.white,
                withShadow: false,
                withBorder: true,
                borderColor: AppColors.primary,
                child: Text(
                  t.viewDoctorDetails,
                  style: context.semiBold12Primary,
                ),
              ),
            ),
            const SizedBox(width: 10),
            CustomButton(
              onPressed: isLoading ? () {} : onDelete,
              size: const Size(44, 40),
              backgroundColor: AppColors.errorItemsBackground,
              withShadow: false,
              withBorder: true,
              borderColor: AppColors.errorItems.withValues(alpha: 0.35),
              child: isLoading
                  ? const CustomLoadingWidget(
                      size: -4,
                      color: AppColors.errorItems,
                    )
                  : const Icon(
                      Icons.delete_outline_rounded,
                      color: AppColors.errorItems,
                      size: 20,
                    ),
            ),
          ],
        );
    }
  }
}
