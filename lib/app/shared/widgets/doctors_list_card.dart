import 'package:doctor_hunt/app/core/router/app_router.dart';
import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';
import 'package:doctor_hunt/app/shared/widgets/doctor_status.dart';
import 'package:doctor_hunt/app/shared/widgets/photo_view.dart';
import 'package:doctor_hunt/app/shared/widgets/shadow_card.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DoctorsListCard extends StatelessWidget {
  const DoctorsListCard({super.key, required this.doctorModel, this.onTap});
  final DoctorModel doctorModel;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ShadowCard(
      onTap:
          onTap ??
          () {
            FocusManager.instance.primaryFocus?.unfocus();
            SystemChannels.textInput.invokeMethod<void>('TextInput.hide');
            DoctorDetailsRoute($extra: doctorModel).push(context);
          },
      horizontalPadding: 12,
      verticalPadding: 12,
      child: Row(
        children: [
          PhotoView(
            name: doctorModel.name,
            photo: doctorModel.photo,
            radius: 80,
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      doctorModel.name,
                      style: context.semiBold18,
                      overflow: TextOverflow.ellipsis,
                    ),
                    DoctorStatus(isActive: doctorModel.isActive),
                  ],
                ),
                Text(doctorModel.specialty, style: context.light12Secondary),
                Row(
                  children: [
                    ...List.generate(
                      5,
                      (index) => Icon(
                        Icons.star_rate_rounded,
                        size: 16,
                        color: doctorModel.rating > index
                            ? AppColors.rateStar
                            : AppColors.secondary,
                      ),
                    ),
                    Spacer(),
                    Text('${doctorModel.rating}', style: context.semiBold14),
                    SizedBox(width: 6),
                    Text(
                      '(${doctorModel.reviews})',
                      style: context.medium14Secondary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
