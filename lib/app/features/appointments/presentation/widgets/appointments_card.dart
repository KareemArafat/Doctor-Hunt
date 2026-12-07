import 'package:doctor_hunt/app/core/extensions/date_time_exensions.dart';
import 'package:doctor_hunt/app/core/widgets/custom_divider.dart';
import 'package:doctor_hunt/app/features/appointments/data/models/appointment_model.dart';
import 'package:doctor_hunt/app/features/appointments/presentation/widgets/appointmens_info_item.dart';
import 'package:doctor_hunt/app/features/appointments/presentation/widgets/appointments_action_button.dart';
import 'package:doctor_hunt/app/features/appointments/presentation/widgets/appointments_status_badge.dart';
import 'package:doctor_hunt/app/shared/widgets/photo_view.dart';
import 'package:doctor_hunt/app/shared/widgets/shadow_card.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AppointmentCard extends StatelessWidget {
  const AppointmentCard({
    super.key,
    required this.appointment,
    this.isLoading = false,
    this.onEdit,
    this.onCancel,
    this.onDelete,
    this.onViewDoctorDetails,
  });

  final AppointmentModel appointment;
  final bool isLoading;
  final VoidCallback? onEdit;
  final VoidCallback? onCancel;
  final VoidCallback? onDelete;
  final VoidCallback? onViewDoctorDetails;

  @override
  Widget build(BuildContext context) {
    return ShadowCard(
      horizontalPadding: 14,
      verticalPadding: 14,
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: PhotoView(
                  name: appointment.doctorName,
                  photo: appointment.doctorPhoto,
                  radius: 50,
                  isAvatar: false,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appointment.doctorName,
                      style: context.bold16,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      appointment.doctorSpecialty,
                      style: context.regular12Secondary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              AppointmentStatusBadge(status: appointment.status),
            ],
          ),
          const SizedBox(height: 12),
          const CustomDivider(),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: AppointmentInfoItem(
                  icon: FontAwesomeIcons.calendarDay.data,
                  label: t.appointmentDate,
                  value: appointment.date.toDisplayDate(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AppointmentInfoItem(
                  icon: Icons.access_time_rounded,
                  label: t.appointmentTime,
                  value: appointment.time,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          AppointmentInfoItem(
            icon: FontAwesomeIcons.dollarSign.data,
            label: t.consultationFee,
            value: '\$${appointment.consultationFee.toStringAsFixed(2)}',
          ),
          const SizedBox(height: 14),
          AppointmentsActionButton(
            appointmentStatus: appointment.status,
            isLoading: isLoading,
            onCancel: onCancel,
            onDelete: onDelete,
            onEdit: onEdit,
            onViewDoctorDetails: onViewDoctorDetails,
          ),
        ],
      ),
    );
  }
}
