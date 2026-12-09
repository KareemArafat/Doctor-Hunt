import 'package:doctor_hunt/app/core/extensions/custom_snack_bar.dart';
import 'package:doctor_hunt/app/core/router/app_router.dart';
import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/utils/validators.dart';
import 'package:doctor_hunt/app/core/widgets/custom_app_bar.dart';
import 'package:doctor_hunt/app/core/widgets/custom_button.dart';
import 'package:doctor_hunt/app/core/widgets/custom_loading_widget.dart';
import 'package:doctor_hunt/app/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/app/core/widgets/custom_text_button.dart';
import 'package:doctor_hunt/app/core/widgets/custom_text_field.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/controllers/all_doctors_cubit/all_doctors_cubit.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/controllers/edit_doctor_cubit/edit_doctor_cubit.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/widgets/change_status_field.dart';
import 'package:doctor_hunt/app/shared/functions/pick_image.dart';
import 'package:doctor_hunt/app/shared/functions/upload_image.dart';
import 'package:doctor_hunt/app/shared/widgets/photo_view.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/widgets/specialty_drop_menu.dart';
import 'package:doctor_hunt/generated/app_images.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class EditDoctorPage extends StatefulWidget {
  const EditDoctorPage({super.key, required this.doctorModel});
  final DoctorModel doctorModel;

  @override
  State<EditDoctorPage> createState() => _EditDoctorPageState();
}

class _EditDoctorPageState extends State<EditDoctorPage> {
  final GlobalKey<FormState> formKey = GlobalKey();
  late TextEditingController nameController;
  late TextEditingController feeController;
  late ValueNotifier<bool> statusNotifier;
  late ValueNotifier<String> specialtyNotifier;
  late ValueNotifier<String?> photoNotifier;
  bool photoMissing = false;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.doctorModel.name);
    feeController = TextEditingController(
      text: widget.doctorModel.consultationFee.toString(),
    );
    statusNotifier = ValueNotifier<bool>(widget.doctorModel.isActive);
    specialtyNotifier = ValueNotifier(widget.doctorModel.specialty);
    photoNotifier = ValueNotifier(widget.doctorModel.photo);
  }

  @override
  void dispose() {
    nameController.dispose();
    feeController.dispose();
    statusNotifier.dispose();
    specialtyNotifier.dispose();
    photoNotifier.dispose();
    super.dispose();
  }

  Future<void> _selectPhoto() async {
    final path = await pickImage(context: context);
    if (path != null) {
      photoNotifier.value = path;
    }
  }

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.white,
        insetPadding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(t.deleteDoctor, style: context.bold20),
        content: Text(
          t.deleteDoctorConfirmationMessage,
          style: context.regular16Secondary,
        ),
        actions: [
          CustomTextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(t.cancel, style: context.medium16Primary),
          ),
          CustomTextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(t.yes, style: context.medium16Primary),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    context.read<EditDoctorCubit>().deleteDoctor(id: widget.doctorModel.id!);
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(title: t.editDoctor),
              SizedBox(height: 50),
              ValueListenableBuilder<String?>(
                valueListenable: photoNotifier,
                builder: (context, photo, _) {
                  return PhotoView(
                    name: widget.doctorModel.name,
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
                  child: Text(
                    t.tapPhotoToChange,
                    style: context.medium12Primary,
                  ),
                ),
              ),
              SizedBox(height: 30),
              Text(t.doctorName, style: context.medium12),
              SizedBox(height: 8),
              CustomTextField(
                controller: nameController,
                validator: Validators.validateName,
                prefixIcon: Icon(
                  FontAwesomeIcons.userDoctor.data,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              SizedBox(height: 20),
              Text(t.medicalSpecialty, style: context.medium12),
              SizedBox(height: 8),
              SpecialtyDropMenu(
                valueListenable: specialtyNotifier,
                prefixIcon: Icon(
                  FontAwesomeIcons.stethoscope.data,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              SizedBox(height: 20),
              Text(t.consultationFee, style: context.medium12),
              SizedBox(height: 8),
              CustomTextField(
                controller: feeController,
                hintText: t.feeHint,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: false,
                  signed: false,
                ),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: Validators.validateInteger,
                prefixIcon: Icon(
                  FontAwesomeIcons.dollarSign.data,
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
              SizedBox(height: 20),
              Text(t.doctorStatus, style: context.medium12),
              SizedBox(height: 8),
              ChangeStatusField(statusNotifier: statusNotifier),
              SizedBox(height: 50),
              BlocConsumer<EditDoctorCubit, EditDoctorState>(
                listener: (context, state) async {
                  if (state is EditDoctorSuccess) {
                    final allDoctorsCubit = context.read<AllDoctorsCubit>();
                    context.showCustomSnackBar(
                      message: photoMissing
                          ? 'Doctor saved, but the photo was not updated. Please pick it again.'
                          : t.doctorEditedSuccessfully,
                      status: photoMissing
                          ? SnackBarStatus.warning
                          : SnackBarStatus.success,
                    );
                    await allDoctorsCubit.getAllDoctors();
                    if (!mounted) return;
                    const AdminMainRoute().go(context);
                  } else if (state is DeleteDoctorSuccess) {
                    final allDoctorsCubit = context.read<AllDoctorsCubit>();
                    context.showCustomSnackBar(
                      message: t.doctorDeletedSuccessfully,
                      status: SnackBarStatus.success,
                    );
                    await allDoctorsCubit.getAllDoctors();
                    if (!mounted) return;
                    const AdminMainRoute().go(context);
                  } else if (state is EditDoctorFailure) {
                    context.showCustomSnackBar(message: state.errorMessage);
                  } else if (state is DeleteDoctorFailure) {
                    context.showCustomSnackBar(message: state.errorMessage);
                  }
                },
                builder: (context, state) {
                  return Column(
                    children: [
                      CustomButton(
                        onPressed: state is EditDoctorLoading
                            ? () {}
                            : () async {
                                if (formKey.currentState!.validate()) {
                                  final cubit =
                                      context.read<EditDoctorCubit>();
                                  final photo = photoNotifier.value;
                                  final photoFound = await imageExists(photo);
                                  if (!mounted) return;
                                  photoMissing = !photoFound;
                                  if (!photoFound) {
                                    photoNotifier.value =
                                        widget.doctorModel.photo;
                                  }
                                  cubit.editDoctor(
                                    doctorModel: widget.doctorModel.copyWith(
                                      name: nameController.text.trim(),
                                      photo: photoFound
                                          ? photo
                                          : widget.doctorModel.photo,
                                      specialty: specialtyNotifier.value,
                                      consultationFee: int.parse(
                                        feeController.text.trim(),
                                      ),
                                      isActive: statusNotifier.value,
                                    ),
                                  );
                                }
                              },
                        child: state is EditDoctorLoading
                            ? CustomLoadingWidget(size: -2)
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.check, size: 20),
                                  SizedBox(width: 8),
                                  Text(
                                    t.saveChanges,
                                    style: context.semiBold14White,
                                  ),
                                ],
                              ),
                      ),
                      SizedBox(height: 10),
                      Center(
                        child: CustomButton(
                          backgroundColor: AppColors.errorItemsBackground,
                          withShadow: false,
                          onPressed: state is DeleteDoctorLoading
                              ? () {}
                              : _confirmDelete,
                          child: state is DeleteDoctorLoading
                              ? CustomLoadingWidget(size: -2)
                              : Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.delete,
                                      size: 18,
                                      color: AppColors.errorItems,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      t.deleteDoctor,
                                      style: context.semiBold12ErrorItems,
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
