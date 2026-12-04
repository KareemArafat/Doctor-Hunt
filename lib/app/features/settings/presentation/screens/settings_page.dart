import 'package:doctor_hunt/app/core/router/app_router.dart';
import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/widgets/custom_button.dart';
import 'package:doctor_hunt/app/core/widgets/custom_divider.dart';
import 'package:doctor_hunt/app/core/widgets/custom_list_tile.dart';
import 'package:doctor_hunt/app/features/settings/presentation/widgets/logout_confirm.dart';
import 'package:doctor_hunt/app/features/settings/presentation/widgets/user_info_card.dart';
import 'package:doctor_hunt/app/shared/widgets/shadow_card.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(t.settings, style: context.bold18),
        ),
        const SizedBox(height: 20),
        UserInfoCard(),
        const SizedBox(height: 24),
        ShadowCard(
          child: Column(
            children: [
              CustomListTile(
                prefix: Icon(
                  Icons.manage_accounts,
                  size: 20,
                  color: AppColors.primary,
                ),
                title: t.editProfile,
                onTap: () => EditProfileRoute().push(context),
              ),
              CustomDivider(),
              CustomListTile(
                prefix: Icon(
                  Icons.privacy_tip_outlined,
                  size: 20,
                  color: AppColors.primary,
                ),
                title: t.privacyPolicy,
                onTap: () => PrivacyPolicyRoute().push(context),
              ),
              CustomDivider(),

              CustomListTile(
                prefix: Icon(
                  Icons.info_outlined,
                  size: 20,
                  color: AppColors.primary,
                ),
                title: t.buildVersion,
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.itemsBackground,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text('V10.1.1', style: context.semiBold12Secondary),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 30),
        CustomButton(
          withShadow: false,
          backgroundColor: AppColors.errorItemsBackground,
          onPressed: () => showDialog(
            context: context,
            builder: (context) => LogoutConfirm(),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.logout, color: AppColors.errorItems, size: 16),
              const SizedBox(width: 4),
              Text(t.Logout, style: context.semiBold14ErrorItems),
            ],
          ),
        ),
      ],
    );
  }
}
