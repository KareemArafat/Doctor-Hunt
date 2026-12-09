import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/widgets/custom_loading_widget.dart';
import 'package:doctor_hunt/app/core/widgets/empty_state_widget.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/controllers/all_doctors_cubit/all_doctors_cubit.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/controllers/search_cubit/search_cubit.dart';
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
import 'package:doctor_hunt/app/core/widgets/app_error.dart';

class AdminDoctorsPage extends StatefulWidget {
  const AdminDoctorsPage({super.key});

  @override
  State<AdminDoctorsPage> createState() => _AdminDoctorsPageState();
}

class _AdminDoctorsPageState extends State<AdminDoctorsPage> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _searchFocusNode.addListener(_onSearchFocusChanged);
    context.read<AdminSearchCubit>().clear();
    context.read<AllDoctorsCubit>().getAllDoctors();
  }

  void _onSearchFocusChanged() {
    if (_searchFocusNode.hasFocus) return;
    final searchCubit = context.read<AdminSearchCubit>();
    if (_searchController.text.isEmpty && !searchCubit.isSearching) return;
    _searchController.clear();
    searchCubit.clear();
  }

  @override
  void dispose() {
    _searchFocusNode.removeListener(_onSearchFocusChanged);
    _searchFocusNode.dispose();
    _searchController.dispose();
    super.dispose();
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

        final allDoctorsList = state is AllDoctorsSuccess
            ? state.doctorsList
            : <DoctorModel>[];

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
              controller: _searchController,
              focusNode: _searchFocusNode,
              onChanged: (value) =>
                  context.read<AdminSearchCubit>().searchDoctors(value),
            ),
            SizedBox(height: 8),
            Expanded(
              child: state is AllDoctorsSuccess
                  ? BlocBuilder<AdminSearchCubit, AdminSearchState>(
                      builder: (context, searchState) {
                        final doctorsList = context
                            .read<AdminSearchCubit>()
                            .visibleDoctors(allDoctorsList);
                        final isSearching = searchState is AdminSearchActive;
                        return doctorsList.isEmpty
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
                                itemBuilder: (context, index) =>
                                    DoctorsListCard(
                                      doctorModel: doctorsList[index],
                                    ),
                              );
                      },
                    )
                  : state is AllDoctorsFailure
                  ? AppError(message: state.errorMessage)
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
