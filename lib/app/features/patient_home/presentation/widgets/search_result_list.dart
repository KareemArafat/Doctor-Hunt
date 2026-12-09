import 'package:doctor_hunt/app/core/router/app_router.dart';
import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/widgets/custom_list_tile.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';
import 'package:doctor_hunt/app/shared/widgets/shadow_card.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SearchResultsList extends StatelessWidget {
  const SearchResultsList({super.key, required this.doctorsList});
  final List<DoctorModel> doctorsList;

  @override
  Widget build(BuildContext context) {
    return ShadowCard(
      child: ListView.separated(
        padding: EdgeInsets.symmetric(vertical: 4),
        itemCount: doctorsList.length,
        separatorBuilder: (context, index) =>
            const Divider(height: 1, color: AppColors.cardBorder),
        itemBuilder: (context, index) {
          final doctor = doctorsList[index];
          return CustomListTile(
            prefix: Center(
              child: Text(
                doctor.name.isNotEmpty ? doctor.name[0].toUpperCase() : '?',
                style: context.bold14Primary,
              ),
            ),
            title: doctor.name,
            description: doctor.specialty,
            onTap: () {
              FocusManager.instance.primaryFocus?.unfocus();
              SystemChannels.textInput.invokeMethod<void>('TextInput.hide');
              PatientDoctorDetailsRoute($extra: doctor).push(context);
            },
          );
        },
      ),
    );
  }
}
