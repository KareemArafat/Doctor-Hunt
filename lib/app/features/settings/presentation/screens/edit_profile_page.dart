import 'package:doctor_hunt/app/core/extensions/custom_snack_bar.dart';
import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/utils/validators.dart';
import 'package:doctor_hunt/app/core/widgets/custom_app_bar.dart';
import 'package:doctor_hunt/app/core/widgets/custom_button.dart';
import 'package:doctor_hunt/app/core/widgets/custom_loading_widget.dart';
import 'package:doctor_hunt/app/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/app/core/widgets/custom_text_button.dart';
import 'package:doctor_hunt/app/core/widgets/custom_text_field.dart';
import 'package:doctor_hunt/app/features/settings/presentation/controllers/edit_admin_profile_cubit/edit_admin_profile_cubit.dart';
import 'package:doctor_hunt/app/shared/controllers/user_model_cubit/user_model_cubit.dart';
import 'package:doctor_hunt/app/features/settings/presentation/widgets/change_password_bottom_sheet.dart';
import 'package:doctor_hunt/app/shared/functions/account_type.dart';
import 'package:doctor_hunt/app/shared/functions/pick_image.dart';
import 'package:doctor_hunt/app/shared/functions/upload_image.dart';
import 'package:doctor_hunt/app/shared/widgets/photo_view.dart';
import 'package:doctor_hunt/app/features/auth/data/models/user_model.dart';
import 'package:doctor_hunt/generated/app_images.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final GlobalKey<FormState> formKey = GlobalKey();
  late UserModel userModel;
  late TextEditingController nameController;
  late ValueNotifier<String?> photoNotifier;
  bool signedInWithGoogle = false;
  bool photoMissing = false;

  @override
  void initState() {
    super.initState();
    userModel = context.read<UserModelCubit>().userModel;
    nameController = TextEditingController(text: userModel.name);
    photoNotifier = ValueNotifier(userModel.photo);
    signedInWithGoogle = usesGoogleSignIn();
  }

  @override
  void dispose() {
    nameController.dispose();
    photoNotifier.dispose();
    super.dispose();
  }

  Future<void> _selectPhoto() async {
    final path = await pickImage(context: context);
    if (path != null) {
      photoNotifier.value = path;
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      scrollable: true,
      body: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppBar(title: t.editProfile),
            SizedBox(height: 50),
            ValueListenableBuilder<String?>(
              valueListenable: photoNotifier,
              builder: (context, photo, _) {
                return PhotoView(
                  name: userModel.name,
                  photo: photo,
                  icon: AppImages.assetsIconsCamera,
                  radius: 112,
                  onTap: _selectPhoto,
                );
              },
            ),
            SizedBox(height: 10),
            Center(
              child: GestureDetector(
                onTap: _selectPhoto,
                child: Text(t.tapPhotoToChange, style: context.medium12Primary),
              ),
            ),
            SizedBox(height: 30),
            Text(t.fullName, style: context.medium12),
            SizedBox(height: 8),
            CustomTextField(
              controller: nameController,
              validator: Validators.validateName,
              prefixIcon: Icon(Icons.person, color: AppColors.primary),
            ),
            SizedBox(height: 20),
            Text(t.emailAddress, style: context.medium12),
            SizedBox(height: 8),
            CustomTextField(
              isReadOnly: true,
              text: userModel.email,
              prefixIcon: Icon(Icons.email, color: AppColors.primary),
            ),
            if (!signedInWithGoogle) ...[
              SizedBox(height: 20),
              Text(t.password, style: context.medium12),
              SizedBox(height: 8),
              CustomTextField(
                isReadOnly: true,
                text: '∗∗∗∗∗∗∗∗∗',
                prefixIcon: Icon(Icons.password, color: AppColors.primary),
                suffixIcon: CustomTextButton(
                  onPressed: () async => showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (context) => const ChangePasswordBottomSheet(),
                  ),
                  child: Text(t.change, style: context.regular12Primary),
                ),
              ),
            ],
            Spacer(),
            BlocConsumer<EditProfileCubit, EditProfileState>(
              listener: (context, state) {
                if (state is EditProfileSuccess) {
                  context.read<UserModelCubit>().getUserModel();
                  context.showCustomSnackBar(
                    message: photoMissing
                        ? 'Profile saved, but the photo was not updated. Please pick it again.'
                        : t.profileEditedSuccessfully,
                    status: photoMissing
                        ? SnackBarStatus.warning
                        : SnackBarStatus.success,
                  );
                } else if (state is EditProfileFailure) {
                  context.showCustomSnackBar(message: state.message);
                }
              },
              builder: (context, state) {
                return CustomButton(
                  onPressed: state is EditProfileLoading
                      ? () {}
                      : () async {
                          if (formKey.currentState!.validate()) {
                            final cubit = context.read<EditProfileCubit>();
                            final photo = photoNotifier.value;
                            final photoFound = await imageExists(photo);
                            if (!mounted) return;
                            photoMissing = !photoFound;
                            if (!photoFound) {
                              photoNotifier.value = userModel.photo;
                            }
                            final updatedUser = userModel.copyWith(
                              name: nameController.text.trim(),
                              photo: photoFound ? photo : userModel.photo,
                            );
                            cubit.editProfile(userModel: updatedUser);
                          }
                        },
                  size: Size(350, 50),
                  child: state is EditProfileLoading
                      ? CustomLoadingWidget(size: -2)
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.check, size: 20),
                            SizedBox(width: 8),
                            Text(t.saveChanges, style: context.semiBold14White),
                          ],
                        ),
                );
              },
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
