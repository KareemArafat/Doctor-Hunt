import 'dart:async';

import 'package:doctor_hunt/app/core/router/app_router.dart';
import 'package:doctor_hunt/app/core/utils/shared_pref.dart';
import 'package:doctor_hunt/app/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/generated/app_images.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer(const Duration(seconds: 3), () async {
      final onboardingValue = await SharedPref.getOnboarding();
      final isAdmin = await SharedPref.getIsAdmin();
      final isSignedIn = FirebaseAuth.instance.currentUser != null;
      if (!mounted) return;
      if (onboardingValue) {
        const Onboarding1Route().go(context);
        return;
      }
      if (!isSignedIn || isAdmin == null) {
        const ChooseRuleRoute().go(context);
        return;
      }
      isAdmin
          ? const AdminMainRoute().go(context)
          : const PatientMainRoute().go(context);
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              AppImages.assetsIconsLogo,
              height: 80,
              width: 80,
            ),
          ),
          const SizedBox(height: 10),
          Text(t.appName, style: context.bold24),
        ],
      ),
    );
  }
}
