import 'package:doctor_hunt/app/core/widgets/custom_app_bar.dart';
import 'package:doctor_hunt/app/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/app/core/widgets/empty_state_widget.dart';
import 'package:doctor_hunt/app/features/patient_home/presentation/controllers/search_cubit/search_cubit.dart';
import 'package:doctor_hunt/app/features/patient_home/presentation/widgets/search_result_list.dart';
import 'package:doctor_hunt/app/shared/widgets/doctors_search_bar.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:doctor_hunt/app/core/widgets/app_error.dart';
import 'package:doctor_hunt/app/core/widgets/app_loading.dart';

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
                  return const AppLoading();
                }
                if (state is SearchFailure) {
                  return AppError(message: state.message);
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
          SizedBox(height: 10),
        ],
      ),
    );
  }
}
