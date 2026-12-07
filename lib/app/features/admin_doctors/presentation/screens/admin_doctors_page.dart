import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/widgets/custom_error_widget.dart';
import 'package:doctor_hunt/app/core/widgets/custom_loading_widget.dart';
import 'package:doctor_hunt/app/core/widgets/empty_state_widget.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/controllers/all_doctors_cubit/all_doctors_cubit.dart';
import 'package:doctor_hunt/app/features/main/presentation/widgets/admin_app_bar.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';
import 'package:doctor_hunt/app/shared/widgets/doctors_list_card.dart';
import 'package:doctor_hunt/app/shared/widgets/doctors_search_bar.dart';
import 'package:doctor_hunt/app/shared/widgets/shadow_card.dart';
import 'package:doctor_hunt/generated/app_images.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminDoctorsPage extends StatefulWidget {
  const AdminDoctorsPage({super.key});

  @override
  State<AdminDoctorsPage> createState() => _AdminDoctorsPageState();
}

class _AdminDoctorsPageState extends State<AdminDoctorsPage> {
  String _query = '';

  List<DoctorModel> _visibleDoctors(List<DoctorModel> doctorsList) {
    final normalizedQuery = _query.trim().toLowerCase();
    final visibleDoctors = normalizedQuery.isEmpty
        ? List<DoctorModel>.from(doctorsList)
        : doctorsList
              .where(
                (doctor) =>
                    doctor.name.toLowerCase().contains(normalizedQuery) ||
                    doctor.specialty.toLowerCase().contains(normalizedQuery),
              )
              .toList();

    visibleDoctors.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return visibleDoctors;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllDoctorsCubit, AllDoctorsState>(
      builder: (context, state) {
        String totalDoctors = '--';
        String activeDoctors = '--';

        if (state is AllDoctorsSuccess) {
          final totalList = state.doctorsList;
          final activeCount = totalList.where((e) => e.isActive).length;
          totalDoctors = '${totalList.length}';
          activeDoctors = '$activeCount';
        }

        final doctorsList = state is AllDoctorsSuccess
            ? _visibleDoctors(state.doctorsList)
            : <DoctorModel>[];
        final isSearching = _query.trim().isNotEmpty;

        return Column(
          children: [
            AdminAppBar(title: t.doctors),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ShadowCard(
                    height: 75,
                    horizontalPadding: 12,
                    verticalPadding: 12,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.totalDoctors, style: context.regular11Secondary),
                        SizedBox(height: 4),
                        Text(totalDoctors, style: context.bold18),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ShadowCard(
                    height: 75,
                    horizontalPadding: 12,
                    verticalPadding: 12,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t.activeDoctors,
                          style: context.regular11Secondary,
                        ),
                        SizedBox(height: 4),
                        Text(activeDoctors, style: context.bold18),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            DoctorsSearchBar(
              onChanged: (value) => setState(() => _query = value),
            ),
            SizedBox(height: 8),
            Expanded(
              child: state is AllDoctorsSuccess
                  ? doctorsList.isEmpty
                        ? EmptyStateWidget(
                            image: isSearching
                                ? null
                                : AppImages.assetsIconsAddDoctors,
                            icon: isSearching ? Icons.search_off : null,
                            title: t.noDoctorsFound,
                            description: isSearching
                                ? null
                                : t.noDoctorsFoundDescription,
                          )
                        : ListView.separated(
                            padding: EdgeInsets.symmetric(vertical: 20),
                            itemCount: doctorsList.length,
                            separatorBuilder: (context, index) =>
                                SizedBox(height: 10),
                            itemBuilder: (context, index) => DoctorsListCard(
                              doctorModel: doctorsList[index],
                            ),
                          )
                  : state is AllDoctorsFailure
                  ? CustomErrorWidget(message: state.errorMessage)
                  : Center(
                      child: CustomLoadingWidget(
                        size: -2,
                        color: AppColors.primary,
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }
}
