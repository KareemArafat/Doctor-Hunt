import 'package:doctor_hunt/app/shared/controllers/user_model_cubit/user_model_cubit.dart';
import 'package:doctor_hunt/app/shared/widgets/photo_view.dart';
import 'package:doctor_hunt/app/shared/widgets/shadow_card.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserInfoCard extends StatelessWidget {
  const UserInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.select(
      (UserModelCubit cubit) => (
        name: cubit.userModel.name,
        email: cubit.userModel.email,
        photo: cubit.userModel.photo,
      ),
    );

    return ShadowCard(
      horizontalPadding: 16,
      verticalPadding: 16,
      child: Row(
        children: [
          PhotoView(name: user.name, photo: user.photo, radius: 50),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  user.name,
                  style: context.bold16,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  user.email,
                  style: context.regular12Secondary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
