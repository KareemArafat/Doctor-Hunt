import 'package:doctor_hunt/app/features/admin_doctors/presentation/controllers/availability_cubit/availability_cubit.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/controllers/create_doctor_cubit/create_doctor_cubit.dart';
import 'package:doctor_hunt/app/features/appointments/presentation/controllers/book_appointment_cubit/book_appointment_cubit.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/controllers/edit_doctor_cubit/edit_doctor_cubit.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/screens/create_availability_page.dart';
import 'package:doctor_hunt/app/features/auth/presentation/controllers/login_cubit/login_cubit.dart';
import 'package:doctor_hunt/app/features/auth/presentation/screens/choose_role_page.dart';
import 'package:doctor_hunt/app/features/home/presentation/controllers/doctors_by_specialty_cubit/doctors_by_specialty_cubit.dart';
import 'package:doctor_hunt/app/features/home/presentation/controllers/popular_doctors_cubit/popular_doctors_cubit.dart';
import 'package:doctor_hunt/app/features/home/presentation/controllers/search_cubit/search_cubit.dart';
import 'package:doctor_hunt/app/features/home/presentation/controllers/top_rated_doctors_cubit/top_rated_doctors_cubit.dart';
import 'package:doctor_hunt/app/features/home/presentation/screens/patient_doctor_details_page.dart';
import 'package:doctor_hunt/app/features/home/presentation/screens/see_all_top_rated_doctors_page.dart';
import 'package:doctor_hunt/app/features/home/presentation/screens/search_page.dart';
import 'package:doctor_hunt/app/features/home/presentation/screens/select_date_page.dart';
import 'package:doctor_hunt/app/features/home/presentation/screens/specialty_doctors_page.dart';
import 'package:doctor_hunt/app/features/settings/presentation/controllers/edit_admin_profile_cubit/edit_admin_profile_cubit.dart';
import 'package:doctor_hunt/app/features/settings/presentation/screens/privacy_policy_page.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';
import 'package:doctor_hunt/app/features/main/presentation/screens/admin_main_bottom_bar.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/screens/create_doctor_page.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/screens/manage_availability_page.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/screens/doctor_details_page.dart';
import 'package:doctor_hunt/app/features/settings/presentation/screens/edit_profile_page.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/screens/edit_doctor_page.dart';
import 'package:doctor_hunt/app/features/auth/presentation/controllers/choose_role_cubit/choose_role_cubit.dart';
import 'package:doctor_hunt/app/features/auth/presentation/screens/login_page.dart';
import 'package:doctor_hunt/app/features/auth/presentation/screens/signup_page.dart';
import 'package:doctor_hunt/app/features/home/presentation/screens/see_all_popular_doctors_page.dart';
import 'package:doctor_hunt/app/features/main/presentation/screens/patients_main_bottom_bar.dart';
import 'package:doctor_hunt/app/features/main/presentation/screens/onboarding_page.dart';
import 'package:doctor_hunt/app/features/main/presentation/screens/splash_screen.dart';
import 'package:doctor_hunt/generated/app_images.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
part 'app_router.g.dart';

final GoRouter appRouter = GoRouter(
  routes: $appRoutes,
  errorBuilder: (context, state) => const SplashScreen(),
);

@TypedGoRoute<SplashRoute>(path: '/')
class SplashRoute extends GoRouteData with $SplashRoute {
  const SplashRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SplashScreen();
  }
}

@TypedGoRoute<Onboarding1Route>(path: '/onboarding1')
class Onboarding1Route extends GoRouteData with $Onboarding1Route {
  const Onboarding1Route();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return OnboardingPage(
      image: AppImages.assetsImagesOnboarding1,
      title: t.onboarding1Title,
      onPressed: () => const Onboarding2Route().push(context),
    );
  }
}

@TypedGoRoute<Onboarding2Route>(path: '/onboarding2')
class Onboarding2Route extends GoRouteData with $Onboarding2Route {
  const Onboarding2Route();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return OnboardingPage(
      image: AppImages.assetsImagesOnboarding2,
      title: t.onboarding2Title,
      isRight: true,
      onPressed: () => const Onboarding3Route().push(context),
    );
  }
}

@TypedGoRoute<Onboarding3Route>(path: '/onboarding3')
class Onboarding3Route extends GoRouteData with $Onboarding3Route {
  const Onboarding3Route();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return OnboardingPage(
      image: AppImages.assetsImagesOnboarding3,
      title: t.onboarding3Title,
      isEnd: true,
      onPressed: () => const ChooseRuleRoute().go(context),
    );
  }
}

@TypedGoRoute<ChooseRuleRoute>(path: '/chooseRule')
class ChooseRuleRoute extends GoRouteData with $ChooseRuleRoute {
  const ChooseRuleRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => ChooseRoleCubit(),
      child: const ChooseRolePage(),
    );
  }
}

@TypedGoRoute<SignupRoute>(path: '/signup')
class SignupRoute extends GoRouteData with $SignupRoute {
  const SignupRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SignupPage();
  }
}

@TypedGoRoute<LoginRoute>(path: '/login')
class LoginRoute extends GoRouteData with $LoginRoute {
  const LoginRoute({required this.isAdmin});
  final bool isAdmin;
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: LoginPage(isAdmin: isAdmin),
    );
  }
}

@TypedGoRoute<AdminHomeRoute>(path: '/adminHome')
class AdminHomeRoute extends GoRouteData with $AdminHomeRoute {
  const AdminHomeRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const AdminMainBottomBar();
  }
}

@TypedGoRoute<EditProfileRoute>(path: '/editAProfile')
class EditProfileRoute extends GoRouteData with $EditProfileRoute {
  const EditProfileRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => EditProfileCubit(),
      child: const EditProfilePage(),
    );
  }
}

@TypedGoRoute<CreateDoctorRoute>(path: '/createDoctor')
class CreateDoctorRoute extends GoRouteData with $CreateDoctorRoute {
  const CreateDoctorRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return CreateDoctorPage();
  }
}

@TypedGoRoute<CreateDoctorAvailabilityRoute>(path: '/createDoctorAvailability')
class CreateDoctorAvailabilityRoute extends GoRouteData
    with $CreateDoctorAvailabilityRoute {
  const CreateDoctorAvailabilityRoute({
    required this.name,
    required this.specialty,
    required this.consultationFee,
    this.photo,
  });
  final String name;
  final String specialty;
  final int consultationFee;
  final String? photo;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => CreateDoctorCubit(),
      child: CreateAvailabilityPage(
        name: name,
        specialty: specialty,
        consultationFee: consultationFee,
        photo: photo,
      ),
    );
  }
}

@TypedGoRoute<EditDoctorRoute>(path: '/editDoctor')
class EditDoctorRoute extends GoRouteData with $EditDoctorRoute {
  const EditDoctorRoute({required this.$extra});
  final DoctorModel? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final doctor = $extra;
    if (doctor == null) return const _MissingModelPage();
    return BlocProvider(
      create: (context) => EditDoctorCubit(),
      child: EditDoctorPage(doctorModel: doctor),
    );
  }
}

@TypedGoRoute<DoctorDetailsRoute>(path: '/doctorDetails')
class DoctorDetailsRoute extends GoRouteData with $DoctorDetailsRoute {
  const DoctorDetailsRoute({required this.$extra});
  final DoctorModel? $extra;
  @override
  Widget build(BuildContext context, GoRouterState state) {
    final doctor = $extra;
    if (doctor == null) return const _MissingModelPage();
    return DoctorDetailsPage(doctorModel: doctor);
  }
}

@TypedGoRoute<PatientDoctorDetailsRoute>(path: '/patientDoctorDetails')
class PatientDoctorDetailsRoute extends GoRouteData
    with $PatientDoctorDetailsRoute {
  const PatientDoctorDetailsRoute({required this.$extra});
  final DoctorModel? $extra;
  @override
  Widget build(BuildContext context, GoRouterState state) {
    final doctor = $extra;
    if (doctor == null) return const _MissingModelPage();
    return PatientDoctorDetailsPage(doctorModel: doctor);
  }
}

@TypedGoRoute<SelectDateRoute>(path: '/selectDate')
class SelectDateRoute extends GoRouteData with $SelectDateRoute {
  const SelectDateRoute({required this.$extra});
  final SelectDateArgs? $extra;
  @override
  Widget build(BuildContext context, GoRouterState state) {
    final args = $extra;
    if (args == null) return const _MissingModelPage();
    return BlocProvider(
      create: (context) => BookAppointmentCubit()
        ..loadBookedSlots(doctorId: args.doctorModel.id ?? ''),
      child: SelectDatePage(
        doctorModel: args.doctorModel,
        existingAppointment: args.existingAppointment,
      ),
    );
  }
}

@TypedGoRoute<UserMainRoute>(path: '/userMain')
class UserMainRoute extends GoRouteData with $UserMainRoute {
  const UserMainRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => PopularDoctorsCubit()..getPopularDoctors(),
        ),
        BlocProvider(
          create: (context) => TopRatedDoctorsCubit()..getTopRatedDoctors(),
        ),
      ],
      child: const PatientsMainBottomBar(),
    );
  }
}

@TypedGoRoute<SeeAllPopularDoctorsRoute>(path: '/seeAllPopularDoctors')
class SeeAllPopularDoctorsRoute extends GoRouteData
    with $SeeAllPopularDoctorsRoute {
  const SeeAllPopularDoctorsRoute({required this.$extra});
  final PopularDoctorsCubit $extra;
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider.value(value: $extra, child: SeeAllPopularDoctorsPage());
  }
}

@TypedGoRoute<SeeAllTopRatedDoctorsRoute>(path: '/seeAllTopRatedDoctors')
class SeeAllTopRatedDoctorsRoute extends GoRouteData
    with $SeeAllTopRatedDoctorsRoute {
  const SeeAllTopRatedDoctorsRoute({required this.$extra});
  final TopRatedDoctorsCubit $extra;
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider.value(
      value: $extra,
      child: SeeAllTopRatedDoctorsPage(),
    );
  }
}

@TypedGoRoute<SpecialtyDoctorsRoute>(path: '/specialtyDoctors')
class SpecialtyDoctorsRoute extends GoRouteData with $SpecialtyDoctorsRoute {
  const SpecialtyDoctorsRoute({required this.specialty});
  final String specialty;
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) =>
          DoctorsBySpecialtyCubit()
            ..getDoctorsBySpecialty(specialty: specialty),
      child: SpecialtyDoctorsPage(specialty: specialty),
    );
  }
}

@TypedGoRoute<DoctorAvailabilityRoute>(path: '/doctorAvailability')
class DoctorAvailabilityRoute extends GoRouteData
    with $DoctorAvailabilityRoute {
  const DoctorAvailabilityRoute({required this.$extra});
  final DoctorModel? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final doctor = $extra;
    if (doctor == null) return const _MissingModelPage();
    return BlocProvider(
      create: (context) => AvailabilityCubit(),
      child: ManageAvailabilityPage(doctorModel: doctor),
    );
  }
}

@TypedGoRoute<PrivacyPolicyRoute>(path: '/privacyPolicy')
class PrivacyPolicyRoute extends GoRouteData with $PrivacyPolicyRoute {
  const PrivacyPolicyRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return PrivacyPolicyPage();
  }
}

@TypedGoRoute<SearchRoute>(path: '/search')
class SearchRoute extends GoRouteData with $SearchRoute {
  const SearchRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => SearchCubit(),
      child: const SearchPage(),
    );
  }
}

class _MissingModelPage extends StatefulWidget {
  const _MissingModelPage();

  @override
  State<_MissingModelPage> createState() => _MissingModelPageState();
}

class _MissingModelPageState extends State<_MissingModelPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      const UserMainRoute().go(context);
    });
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
