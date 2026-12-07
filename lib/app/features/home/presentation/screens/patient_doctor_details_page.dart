import 'package:doctor_hunt/app/core/router/app_router.dart';
import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/widgets/custom_app_bar.dart';
import 'package:doctor_hunt/app/core/widgets/custom_button.dart';
import 'package:doctor_hunt/app/core/widgets/custom_divider.dart';
import 'package:doctor_hunt/app/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/app/features/home/presentation/screens/visit_rafting_bar.dart';
import 'package:doctor_hunt/app/features/favorite/presentation/widgets/favorite_button.dart';
import 'package:doctor_hunt/app/features/home/presentation/screens/select_date_page.dart';
import 'package:doctor_hunt/app/features/home/presentation/widgets/doctor_schedule_card.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';
import 'package:doctor_hunt/app/shared/widgets/photo_view.dart';
import 'package:doctor_hunt/app/shared/widgets/shadow_card.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PatientDoctorDetailsPage extends StatelessWidget {
  const PatientDoctorDetailsPage({super.key, required this.doctorModel});

  final DoctorModel doctorModel;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              children: [
                CustomAppBar(
                  title: t.doctorDetails,
                  trailing: doctorModel.id != null
                      ? FavoriteButton(doctorId: doctorModel.id!)
                      : null,
                ),
                const SizedBox(height: 24),
                ShadowCard(
                  horizontalPadding: 16,
                  verticalPadding: 16,
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: PhotoView(
                          name: doctorModel.name,
                          photo: doctorModel.photo,
                          radius: 76,
                          isAvatar: false,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              doctorModel.name,
                              style: context.bold18,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              doctorModel.specialty,
                              style: context.regular14Secondary,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star_rate_rounded,
                                  size: 18,
                                  color: AppColors.rateStar,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${doctorModel.rating}',
                                  style: context.semiBold14,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  '(${doctorModel.reviews} ${t.reviews.toLowerCase()})',
                                  style: context.regular12Secondary,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                ShadowCard(
                  horizontalPadding: 14,
                  verticalPadding: 12,
                  child: VisitRatingBar(title: t.rateDoctor),
                ),
                const SizedBox(height: 16),
                ShadowCard(
                  child: Column(
                    children: [
                      _DoctorInfoRow(
                        icon: FontAwesomeIcons.stethoscope.data,
                        label: t.specialty,
                        value: doctorModel.specialty,
                      ),
                      const CustomDivider(),
                      _DoctorInfoRow(
                        icon: FontAwesomeIcons.dollarSign.data,
                        label: t.consultationFee,
                        value:
                            '\$${doctorModel.consultationFee.toStringAsFixed(2)}',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                DoctorScheduleCard(availability: doctorModel.availability),
                const Spacer(),
                const SizedBox(height: 24),
                CustomButton(
                  onPressed: () => SelectDateRoute(
                    $extra: SelectDateArgs(doctorModel: doctorModel),
                  ).push(context),
                  child: Text(t.bookNow, style: context.semiBold16White),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DoctorInfoRow extends StatelessWidget {
  const _DoctorInfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: AppColors.itemsBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 18, color: AppColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: context.regular12Secondary),
                const SizedBox(height: 2),
                Text(value, style: context.semiBold16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
