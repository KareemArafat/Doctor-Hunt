import 'package:doctor_hunt/app/core/router/app_router.dart';
import 'package:doctor_hunt/app/core/widgets/custom_app_bar.dart';
import 'package:doctor_hunt/app/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/app/core/widgets/empty_state_widget.dart';
import 'package:doctor_hunt/app/features/patient_home/presentation/controllers/popular_doctors_cubit/popular_doctors_cubit.dart';
import 'package:doctor_hunt/app/shared/widgets/doctors_list_card.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:doctor_hunt/app/core/widgets/app_error.dart';
import 'package:doctor_hunt/app/core/widgets/app_loading.dart';

class SeeAllPopularDoctorsPage extends StatelessWidget {
  const SeeAllPopularDoctorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: Column(
        children: [
          CustomAppBar(title: t.popularDoctors),
          Expanded(
            child: BlocBuilder<PopularDoctorsCubit, PopularDoctorsState>(
              builder: (context, state) {
                if (state is PopularDoctorsSuccess) {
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
                          icon: Icons.local_fire_department_outlined,
                          title: t.noPopularDoctors,
                        );
                } else if (state is PopularDoctorsFailure) {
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
