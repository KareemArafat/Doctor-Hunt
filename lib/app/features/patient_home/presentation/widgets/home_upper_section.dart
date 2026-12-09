import 'package:doctor_hunt/app/core/router/app_router.dart';
import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/shared/controllers/user_model_cubit/user_model_cubit.dart';
import 'package:doctor_hunt/app/shared/widgets/doctors_search_bar.dart';
import 'package:doctor_hunt/app/shared/widgets/photo_view.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeUpperSection extends StatelessWidget {
  const HomeUpperSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
            color: AppColors.primary,
          ),
        ),
        SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: BlocBuilder<UserModelCubit, UserModelState>(
                  builder: (context, state) {
                    final user = context.read<UserModelCubit>().userModel;
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hi ${user.name}!',
                                style: context.light20White,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                t.findYourDoctor,
                                style: context.bold26White,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        PhotoView(
                          name: user.name,
                          photo: user.photo,
                          radius: 60,
                          backGroundColor: AppColors.secondary,
                        ),
                      ],
                    );
                  },
                ),
              ),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: DoctorsSearchBar(
                  readOnly: true,
                  onTap: () => const SearchRoute().push(context),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
