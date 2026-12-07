import 'package:doctor_hunt/app/core/router/app_router.dart';
import 'package:doctor_hunt/app/core/utils/validators.dart';
import 'package:doctor_hunt/app/core/widgets/custom_app_bar.dart';
import 'package:doctor_hunt/app/core/widgets/custom_button.dart';
import 'package:doctor_hunt/app/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/app/core/widgets/custom_text_field.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/widgets/specialty_drop_menu.dart';
import 'package:doctor_hunt/app/shared/functions/pick_image.dart';
import 'package:doctor_hunt/app/shared/widgets/photo_view.dart';
import 'package:doctor_hunt/generated/app_images.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CreateDoctorPage extends StatefulWidget {
  const CreateDoctorPage({super.key});

  @override
  State<CreateDoctorPage> createState() => _CreateDoctorPageState();
}

class _CreateDoctorPageState extends State<CreateDoctorPage> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final feeController = TextEditingController();
  final specialtyNotifier = ValueNotifier<String?>(null);
  final photoNotifier = ValueNotifier<String?>(null);

  @override
  void dispose() {
    nameController.dispose();
    feeController.dispose();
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

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: Form(
        key: formKey,
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomAppBar(title: t.createDoctor),
                  const SizedBox(height: 50),
                  ValueListenableBuilder<String?>(
                    valueListenable: photoNotifier,
                    builder: (context, photo, _) {
                      return GestureDetector(
                        onTap: _selectPhoto,
                        child: Column(
                          children: [
                            Center(
                              child: photo != null
                                  ? PhotoView(
                                      name: nameController.text,
                                      photo: photo,
                                      icon: AppImages.assetsIconsCamera,
                                      radius: 100,
                                    )
                                  : Image.asset(
                                      AppImages.assetsIconsAddPhoto,
                                      height: 100,
                                      width: 100,
                                    ),
                            ),
                            const SizedBox(height: 10),
                            Center(
                              child: Text(
                                t.addPhoto,
                                style: context.medium12Primary,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 30),
                  Text(t.doctorName, style: context.medium12),
                  const SizedBox(height: 8),
                  CustomTextField(
                    controller: nameController,
                    hintText: t.doctorNameExample,
                    validator: (value) => Validators.validateName(value),
                  ),
                  const SizedBox(height: 20),
                  Text(t.medicalSpecialty, style: context.medium12),
                  const SizedBox(height: 8),
                  SpecialtyDropMenu(valueListenable: specialtyNotifier),
                  const SizedBox(height: 20),
                  Text(t.consultationFee, style: context.medium12),
                  const SizedBox(height: 8),
                  CustomTextField(
                    controller: feeController,
                    hintText: t.feeHint,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: false,
                      signed: false,
                    ),
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    validator: (value) => Validators.validateInteger(value),
                  ),
                  const Spacer(),
                  const SizedBox(height: 30),
                  CustomButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        CreateDoctorAvailabilityRoute(
                          name: nameController.text.trim(),
                          specialty: specialtyNotifier.value!,
                          consultationFee: int.parse(feeController.text.trim()),
                          photo: photoNotifier.value,
                        ).push(context);
                      }
                    },
                    child: Text(t.next, style: context.semiBold16White),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
