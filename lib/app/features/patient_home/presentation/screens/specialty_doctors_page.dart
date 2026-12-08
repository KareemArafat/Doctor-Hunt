import 'package:doctor_hunt/app/core/router/app_router.dart';
import 'package:doctor_hunt/app/core/widgets/custom_app_bar.dart';
import 'package:doctor_hunt/app/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/app/core/widgets/empty_state_widget.dart';
import 'package:doctor_hunt/app/features/patient_home/presentation/controllers/doctors_by_specialty_cubit/doctors_by_specialty_cubit.dart';
import 'package:doctor_hunt/app/shared/widgets/doctors_list_card.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:doctor_hunt/app/core/widgets/app_error.dart';
import 'package:doctor_hunt/app/core/widgets/app_loading.dart';

class SpecialtyDoctorsPage extends StatelessWidget {
  const SpecialtyDoctorsPage({super.key, required this.specialty});
  final String specialty;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: Column(
        children: [
          CustomAppBar(title: specialty),
          Expanded(
            child:
                BlocBuilder<DoctorsBySpecialtyCubit, DoctorsBySpecialtyState>(
                  builder: (context, state) {
                    if (state is DoctorsBySpecialtySuccess) {
                      final doctorsList = state.doctorsList;
                      return doctorsList.isNotEmpty
                          ? ListView.separated(
                              padding: const EdgeInsets.symmetric(vertical: 30),
                              itemCount: doctorsList.length,
                              separatorBuilder: (context, index) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, index) => DoctorsListCard(
                                doctorModel: doctorsList[index],
                                onTap: () => PatientDoctorDetailsRoute(
                                  $extra: doctorsList[index],
                                ).push(context),
                              ),
                            )
                          : EmptyStateWidget(
                              icon: Icons.medical_services_outlined,
                              title: t.noDoctorsAvailableForThisSpecialty,
                            );
                    } else if (state is DoctorsBySpecialtyFailure) {
                      return AppError(message: state.message);
                    }
                    return const AppLoading();
                  },
                ),
          ),
        ],
      ),
    );
  }
}
