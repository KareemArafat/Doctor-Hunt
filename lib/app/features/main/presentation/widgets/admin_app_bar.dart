import 'package:doctor_hunt/app/core/router/app_router.dart';
import 'package:doctor_hunt/app/shared/controllers/user_model_cubit/user_model_cubit.dart';
import 'package:doctor_hunt/app/shared/widgets/photo_view.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminAppBar extends StatelessWidget {
  const AdminAppBar({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: context.bold18),
        BlocBuilder<UserModelCubit, UserModelState>(
          builder: (context, state) {
            final userModel = context.read<UserModelCubit>().userModel;
            return GestureDetector(
              onTap: () => EditProfileRoute().push(context),
              child: PhotoView(
                name: userModel.name,
                photo: userModel.photo,
                radius: 30,
                textStyle: context.bold12White,
              ),
            );
          },
        ),
      ],
    );
  }
}
