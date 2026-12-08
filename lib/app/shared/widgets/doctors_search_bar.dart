import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/shared/widgets/shadow_card.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class DoctorsSearchBar extends StatelessWidget {
  const DoctorsSearchBar({
    super.key,
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.autofocus = false,
    this.controller,
    this.focusNode,
  });
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final bool readOnly;
  final bool autofocus;
  final TextEditingController? controller;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return ShadowCard(
      height: 40,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        cursorColor: AppColors.black,
        onChanged: onChanged,
        onTap: onTap,
        readOnly: readOnly,
        autofocus: autofocus,
        style: context.regular12,
        decoration: InputDecoration(
          hintText: t.searchDoctors,
          hintStyle: context.regular12Secondary,
          contentPadding: EdgeInsets.symmetric(horizontal: 12),
          prefixIcon: Icon(
            FontAwesomeIcons.magnifyingGlass.data,
            size: 16,
            color: AppColors.secondary,
          ),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
