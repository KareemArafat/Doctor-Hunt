import 'package:doctor_hunt/app/core/router/app_router.dart';
import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/widgets/empty_state_widget.dart';
import 'package:doctor_hunt/app/features/patient_home/presentation/controllers/popular_doctors_cubit/popular_doctors_cubit.dart';
import 'package:doctor_hunt/app/features/patient_home/presentation/controllers/top_rated_doctors_cubit/top_rated_doctors_cubit.dart';
import 'package:doctor_hunt/app/features/patient_home/presentation/widgets/home_upper_section.dart';
import 'package:doctor_hunt/app/features/patient_home/presentation/widgets/popular_doctors_card.dart';
import 'package:doctor_hunt/app/features/patient_home/presentation/widgets/see_all_button.dart';
import 'package:doctor_hunt/app/features/patient_home/presentation/widgets/specialty_card.dart';
import 'package:doctor_hunt/app/features/patient_home/presentation/widgets/top_rated_doctors_card.dart';
import 'package:doctor_hunt/app/features/review/presentation/controllers/review_cubit/review_cubit.dart';
import 'package:doctor_hunt/generated/app_images.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:doctor_hunt/app/core/widgets/app_error.dart';
import 'package:doctor_hunt/app/core/widgets/app_loading.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    ratingRevision.addListener(_reloadRatings);
  }

  @override
  void dispose() {
    ratingRevision.removeListener(_reloadRatings);
    super.dispose();
  }

  void _reloadRatings() {
    if (!mounted) return;
    context.read<PopularDoctorsCubit>().getPopularDoctors();
    context.read<TopRatedDoctorsCubit>().getTopRatedDoctors();
  }

  @override
  Widget build(BuildContext context) {
    final specialtiesCards = [
      SpecialtyCard(
        color: AppColors.dentistryCard,
        icon: AppImages.assetsIconsDentistry,
        specialty: 'Dentistry',
      ),
      SpecialtyCard(
        color: AppColors.cardiologyCard,
        icon: AppImages.assetsIconsCardiology,
        specialty: 'Cardiology',
      ),
      SpecialtyCard(
        color: AppColors.dermatologyCard,
        icon: AppImages.assetsIconsDermatology,
        specialty: 'Dermatology',
      ),
      SpecialtyCard(
        color: AppColors.ophthalmologyCard,
        icon: AppImages.assetsIconsOphthalmology,
        specialty: 'Ophthalmology',
      ),
      SpecialtyCard(
        color: AppColors.pediatricsCard,
        icon: AppImages.assetsIconsPediatrics,
        specialty: 'Pediatrics',
      ),
      SpecialtyCard(
        color: AppColors.orthopedicsCard,
        icon: AppImages.assetsIconsOrthopedics,
        specialty: 'Orthopedics',
      ),
      SpecialtyCard(
        color: AppColors.neurologyCard,
        icon: AppImages.assetsIconsNeurology,
        specialty: 'Neurology',
      ),
    ];

    return SingleChildScrollView(
      child: Column(
        children: [
          HomeUpperSection(),
          SizedBox(height: 30),
          SizedBox(
            height: 90,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: specialtiesCards.length,
              separatorBuilder: (context, index) => const SizedBox(width: 10),
              itemBuilder: (context, index) => specialtiesCards[index],
            ),
          ),
          SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(t.popularDoctors, style: context.semiBold18),
                SeeAllButton(
                  onTap: () => SeeAllPopularDoctorsRoute(
                    $extra: context.read<PopularDoctorsCubit>(),
                  ).push(context),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            height: 260,
            child: BlocBuilder<PopularDoctorsCubit, PopularDoctorsState>(
              builder: (context, state) {
                if (state is PopularDoctorsSuccess) {
                  final doctorsList = state.doctorsList;
                  return doctorsList.isNotEmpty
                      ? ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: doctorsList.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(width: 10),
                          itemBuilder: (context, index) => PopularDoctorsCard(
                            doctorModel: doctorsList[index],
                          ),
                        )
                      : EmptyStateWidget(
                          dense: true,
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
          SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(t.topRatedDoctors, style: context.semiBold18),
                SeeAllButton(
                  onTap: () => SeeAllTopRatedDoctorsRoute(
                    $extra: context.read<TopRatedDoctorsCubit>(),
                  ).push(context),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            height: 130,
            child: BlocBuilder<TopRatedDoctorsCubit, TopRatedDoctorsState>(
              builder: (context, state) {
                if (state is TopRatedDoctorsSuccess) {
                  final doctorsList = state.doctorsList;
                  return doctorsList.isNotEmpty
                      ? ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: doctorsList.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(width: 10),
                          itemBuilder: (context, index) => TopRatedDoctorsCard(
                            doctorModel: doctorsList[index],
                          ),
                        )
                      : EmptyStateWidget(
                          dense: true,
                          icon: Icons.star_border,
                          title: t.noTopRatedDoctors,
                        );
                } else if (state is TopRatedDoctorsFailure) {
                  return AppError(message: state.message);
                }
                return const AppLoading();
              },
            ),
          ),
          SizedBox(height: 50),
        ],
      ),
    );
  }
}
