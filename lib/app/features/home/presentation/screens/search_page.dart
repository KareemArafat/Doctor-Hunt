import 'package:doctor_hunt/app/core/router/app_router.dart';
import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/widgets/custom_app_bar.dart';
import 'package:doctor_hunt/app/core/widgets/custom_error_widget.dart';
import 'package:doctor_hunt/app/core/widgets/custom_list_tile.dart';
import 'package:doctor_hunt/app/core/widgets/custom_loading_widget.dart';
import 'package:doctor_hunt/app/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/app/core/widgets/empty_state_widget.dart';
import 'package:doctor_hunt/app/features/home/presentation/controller/search_cubit/search_cubit.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';
import 'package:doctor_hunt/app/shared/widgets/doctors_search_bar.dart';
import 'package:doctor_hunt/app/shared/widgets/shadow_card.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: Column(
        children: [
          CustomAppBar(title: t.findDoctors),
          SizedBox(height: 20),
          DoctorsSearchBar(
            autofocus: true,
            onChanged: (value) =>
                context.read<SearchCubit>().searchDoctors(value),
          ),
          SizedBox(height: 16),
          Expanded(
            child: BlocBuilder<SearchCubit, SearchState>(
              builder: (context, state) {
                if (state is SearchLoading) {
                  return Center(
                    child: CustomLoadingWidget(
                      size: 0,
                      color: AppColors.primary,
                    ),
                  );
                }
                if (state is SearchFailure) {
                  return Center(
                    child: CustomErrorWidget(message: state.message),
                  );
                }
                if (state is SearchSuccess) {
                  if (state.doctorsList.isEmpty) {
                    return EmptyStateWidget(
                      icon: Icons.search_off,
                      title: t.noDoctorsFound,
                    );
                  }
                  return SearchResultsList(doctorsList: state.doctorsList);
                }
                return SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}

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
            onTap: () =>
                PatientDoctorDetailsRoute($extra: doctor).push(context),
          );
        },
      ),
    );
  }
}
