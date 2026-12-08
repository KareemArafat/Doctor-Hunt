import 'package:doctor_hunt/app/core/extensions/custom_snack_bar.dart';
import 'package:doctor_hunt/app/features/review/presentation/widgets/visit_rafting_bar.dart';
import 'package:doctor_hunt/app/features/review/presentation/controllers/rating_revision.dart';
import 'package:doctor_hunt/app/features/review/presentation/controllers/review_cubit/review_cubit.dart';
import 'package:doctor_hunt/app/shared/controllers/user_model_cubit/user_model_cubit.dart';
import 'package:doctor_hunt/app/shared/widgets/shadow_card.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DoctorRatingCard extends StatelessWidget {
  const DoctorRatingCard({super.key, required this.doctorId});

  final String doctorId;

  @override
  Widget build(BuildContext context) {
    final patient = context.select((UserModelCubit cubit) => cubit.userModel);
    if (patient.id.isEmpty) return const SizedBox.shrink();

    return BlocConsumer<ReviewCubit, ReviewState>(
      listener: (context, state) {
        if (state is ReviewFailure) {
          context.showCustomSnackBar(message: state.message);
        } else if (state is ReviewLoaded && state.justSubmitted) {
          context.showCustomSnackBar(
            message: t.thanksForRating,
            status: SnackBarStatus.success,
          );
          ratingRevision.value++;
        }
      },
      builder: (context, state) {
        return ShadowCard(
          horizontalPadding: 14,
          verticalPadding: 12,
          child: VisitRatingBar(
            key: ValueKey(state.myRating),
            title: t.rateDoctor,
            initialRating: state.myRating,
            onSubmit: (value) => context.read<ReviewCubit>().submitRating(
              doctorId: doctorId,
              patientId: patient.id,
              patientName: patient.name,
              rating: value,
            ),
          ),
        );
      },
    );
  }
}
