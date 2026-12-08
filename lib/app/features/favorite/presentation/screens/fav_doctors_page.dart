import 'package:doctor_hunt/app/core/extensions/custom_snack_bar.dart';
import 'package:doctor_hunt/app/core/widgets/app_error.dart';
import 'package:doctor_hunt/app/core/widgets/app_loading.dart';
import 'package:doctor_hunt/app/core/widgets/empty_state_widget.dart';
import 'package:doctor_hunt/app/features/favorite/presentation/controllers/fav_cubit/fav_cubit.dart';
import 'package:doctor_hunt/app/features/favorite/presentation/widgets/fav_doctors_card.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavDoctorsPage extends StatelessWidget {
  const FavDoctorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentGeometry.centerLeft,
          child: Text(t.favoriteDoctors, style: context.bold18),
        ),
        SizedBox(height: 20),
        Expanded(
          child: BlocConsumer<FavCubit, FavState>(
            listenWhen: (previous, current) =>
                current is FavFailure && current.doctorsList.isNotEmpty,
            listener: (context, state) {
              if (state is FavFailure) {
                context.showCustomSnackBar(message: state.message);
              }
            },
            builder: (context, state) {
              if (state is FavFailure && state.doctorsList.isEmpty) {
                return AppError(message: state.message);
              }
              if (state.doctorsList.isEmpty) {
                if (state is FavSuccess) {
                  return EmptyStateWidget(
                    icon: Icons.favorite_border,
                    title: t.noFavoriteDoctors,
                  );
                }
                return const AppLoading();
              }
              return GridView.builder(
                padding: EdgeInsets.symmetric(vertical: 20),
                itemCount: state.doctorsList.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  mainAxisExtent: 200,
                ),
                itemBuilder: (context, index) =>
                    FavDoctorsCard(doctorModel: state.doctorsList[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}
