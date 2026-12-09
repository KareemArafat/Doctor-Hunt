// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_router.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $splashRoute,
  $onboarding1Route,
  $onboarding2Route,
  $onboarding3Route,
  $chooseRuleRoute,
  $loginRoute,
  $signupRoute,
  $adminMainRoute,
  $createDoctorRoute,
  $createDoctorAvailabilityRoute,
  $editDoctorRoute,
  $doctorDetailsRoute,
  $doctorAvailabilityRoute,
  $patientMainRoute,
  $searchRoute,
  $specialtyDoctorsRoute,
  $seeAllPopularDoctorsRoute,
  $seeAllTopRatedDoctorsRoute,
  $patientDoctorDetailsRoute,
  $selectDateRoute,
  $editProfileRoute,
  $privacyPolicyRoute,
];

RouteBase get $splashRoute => GoRouteData.$route(
  path: '/',
  hasOverriddenOnExit: false,
  factory: $SplashRoute._fromState,
);

mixin $SplashRoute on GoRouteData {
  static SplashRoute _fromState(GoRouterState state) => const SplashRoute();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $onboarding1Route => GoRouteData.$route(
  path: '/onboarding1',
  hasOverriddenOnExit: false,
  factory: $Onboarding1Route._fromState,
);

mixin $Onboarding1Route on GoRouteData {
  static Onboarding1Route _fromState(GoRouterState state) =>
      const Onboarding1Route();

  @override
  String get location => GoRouteData.$location('/onboarding1');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $onboarding2Route => GoRouteData.$route(
  path: '/onboarding2',
  hasOverriddenOnExit: false,
  factory: $Onboarding2Route._fromState,
);

mixin $Onboarding2Route on GoRouteData {
  static Onboarding2Route _fromState(GoRouterState state) =>
      const Onboarding2Route();

  @override
  String get location => GoRouteData.$location('/onboarding2');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $onboarding3Route => GoRouteData.$route(
  path: '/onboarding3',
  hasOverriddenOnExit: false,
  factory: $Onboarding3Route._fromState,
);

mixin $Onboarding3Route on GoRouteData {
  static Onboarding3Route _fromState(GoRouterState state) =>
      const Onboarding3Route();

  @override
  String get location => GoRouteData.$location('/onboarding3');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $chooseRuleRoute => GoRouteData.$route(
  path: '/chooseRule',
  hasOverriddenOnExit: false,
  factory: $ChooseRuleRoute._fromState,
);

mixin $ChooseRuleRoute on GoRouteData {
  static ChooseRuleRoute _fromState(GoRouterState state) =>
      const ChooseRuleRoute();

  @override
  String get location => GoRouteData.$location('/chooseRule');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $loginRoute => GoRouteData.$route(
  path: '/login',
  hasOverriddenOnExit: false,
  factory: $LoginRoute._fromState,
);

mixin $LoginRoute on GoRouteData {
  static LoginRoute _fromState(GoRouterState state) => LoginRoute(
    isAdmin: _$boolConverter(state.uri.queryParameters['is-admin']!),
  );

  LoginRoute get _self => this as LoginRoute;

  @override
  String get location => GoRouteData.$location(
    '/login',
    queryParams: {'is-admin': _self.isAdmin.toString()},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

bool _$boolConverter(String value) {
  switch (value) {
    case 'true':
      return true;
    case 'false':
      return false;
    default:
      throw UnsupportedError('Cannot convert "$value" into a bool.');
  }
}

RouteBase get $signupRoute => GoRouteData.$route(
  path: '/signup',
  hasOverriddenOnExit: false,
  factory: $SignupRoute._fromState,
);

mixin $SignupRoute on GoRouteData {
  static SignupRoute _fromState(GoRouterState state) => const SignupRoute();

  @override
  String get location => GoRouteData.$location('/signup');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $adminMainRoute => GoRouteData.$route(
  path: '/adminMain',
  hasOverriddenOnExit: false,
  factory: $AdminMainRoute._fromState,
);

mixin $AdminMainRoute on GoRouteData {
  static AdminMainRoute _fromState(GoRouterState state) =>
      const AdminMainRoute();

  @override
  String get location => GoRouteData.$location('/adminMain');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $createDoctorRoute => GoRouteData.$route(
  path: '/createDoctor',
  hasOverriddenOnExit: false,
  factory: $CreateDoctorRoute._fromState,
);

mixin $CreateDoctorRoute on GoRouteData {
  static CreateDoctorRoute _fromState(GoRouterState state) =>
      const CreateDoctorRoute();

  @override
  String get location => GoRouteData.$location('/createDoctor');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $createDoctorAvailabilityRoute => GoRouteData.$route(
  path: '/createDoctorAvailability',
  hasOverriddenOnExit: false,
  factory: $CreateDoctorAvailabilityRoute._fromState,
);

mixin $CreateDoctorAvailabilityRoute on GoRouteData {
  static CreateDoctorAvailabilityRoute _fromState(GoRouterState state) =>
      CreateDoctorAvailabilityRoute(
        name: state.uri.queryParameters['name']!,
        specialty: state.uri.queryParameters['specialty']!,
        consultationFee: int.parse(
          state.uri.queryParameters['consultation-fee']!,
        ),
        photo: state.uri.queryParameters['photo'],
      );

  CreateDoctorAvailabilityRoute get _self =>
      this as CreateDoctorAvailabilityRoute;

  @override
  String get location => GoRouteData.$location(
    '/createDoctorAvailability',
    queryParams: {
      'name': _self.name,
      'specialty': _self.specialty,
      'consultation-fee': _self.consultationFee.toString(),
      if (_self.photo != null) 'photo': _self.photo,
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $editDoctorRoute => GoRouteData.$route(
  path: '/editDoctor',
  hasOverriddenOnExit: false,
  factory: $EditDoctorRoute._fromState,
);

mixin $EditDoctorRoute on GoRouteData {
  static EditDoctorRoute _fromState(GoRouterState state) =>
      EditDoctorRoute($extra: state.extra as DoctorModel);

  EditDoctorRoute get _self => this as EditDoctorRoute;

  @override
  String get location => GoRouteData.$location('/editDoctor');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $doctorDetailsRoute => GoRouteData.$route(
  path: '/doctorDetails',
  hasOverriddenOnExit: false,
  factory: $DoctorDetailsRoute._fromState,
);

mixin $DoctorDetailsRoute on GoRouteData {
  static DoctorDetailsRoute _fromState(GoRouterState state) =>
      DoctorDetailsRoute($extra: state.extra as DoctorModel);

  DoctorDetailsRoute get _self => this as DoctorDetailsRoute;

  @override
  String get location => GoRouteData.$location('/doctorDetails');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $doctorAvailabilityRoute => GoRouteData.$route(
  path: '/doctorAvailability',
  hasOverriddenOnExit: false,
  factory: $DoctorAvailabilityRoute._fromState,
);

mixin $DoctorAvailabilityRoute on GoRouteData {
  static DoctorAvailabilityRoute _fromState(GoRouterState state) =>
      DoctorAvailabilityRoute($extra: state.extra as DoctorModel);

  DoctorAvailabilityRoute get _self => this as DoctorAvailabilityRoute;

  @override
  String get location => GoRouteData.$location('/doctorAvailability');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $patientMainRoute => GoRouteData.$route(
  path: '/patientMain',
  hasOverriddenOnExit: false,
  factory: $PatientMainRoute._fromState,
);

mixin $PatientMainRoute on GoRouteData {
  static PatientMainRoute _fromState(GoRouterState state) =>
      const PatientMainRoute();

  @override
  String get location => GoRouteData.$location('/patientMain');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $searchRoute => GoRouteData.$route(
  path: '/search',
  hasOverriddenOnExit: false,
  factory: $SearchRoute._fromState,
);

mixin $SearchRoute on GoRouteData {
  static SearchRoute _fromState(GoRouterState state) => const SearchRoute();

  @override
  String get location => GoRouteData.$location('/search');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $specialtyDoctorsRoute => GoRouteData.$route(
  path: '/specialtyDoctors',
  hasOverriddenOnExit: false,
  factory: $SpecialtyDoctorsRoute._fromState,
);

mixin $SpecialtyDoctorsRoute on GoRouteData {
  static SpecialtyDoctorsRoute _fromState(GoRouterState state) =>
      SpecialtyDoctorsRoute(specialty: state.uri.queryParameters['specialty']!);

  SpecialtyDoctorsRoute get _self => this as SpecialtyDoctorsRoute;

  @override
  String get location => GoRouteData.$location(
    '/specialtyDoctors',
    queryParams: {'specialty': _self.specialty},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $seeAllPopularDoctorsRoute => GoRouteData.$route(
  path: '/seeAllPopularDoctors',
  hasOverriddenOnExit: false,
  factory: $SeeAllPopularDoctorsRoute._fromState,
);

mixin $SeeAllPopularDoctorsRoute on GoRouteData {
  static SeeAllPopularDoctorsRoute _fromState(GoRouterState state) =>
      SeeAllPopularDoctorsRoute($extra: state.extra as PopularDoctorsCubit);

  SeeAllPopularDoctorsRoute get _self => this as SeeAllPopularDoctorsRoute;

  @override
  String get location => GoRouteData.$location('/seeAllPopularDoctors');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $seeAllTopRatedDoctorsRoute => GoRouteData.$route(
  path: '/seeAllTopRatedDoctors',
  hasOverriddenOnExit: false,
  factory: $SeeAllTopRatedDoctorsRoute._fromState,
);

mixin $SeeAllTopRatedDoctorsRoute on GoRouteData {
  static SeeAllTopRatedDoctorsRoute _fromState(GoRouterState state) =>
      SeeAllTopRatedDoctorsRoute($extra: state.extra as TopRatedDoctorsCubit);

  SeeAllTopRatedDoctorsRoute get _self => this as SeeAllTopRatedDoctorsRoute;

  @override
  String get location => GoRouteData.$location('/seeAllTopRatedDoctors');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $patientDoctorDetailsRoute => GoRouteData.$route(
  path: '/patientDoctorDetails',
  hasOverriddenOnExit: false,
  factory: $PatientDoctorDetailsRoute._fromState,
);

mixin $PatientDoctorDetailsRoute on GoRouteData {
  static PatientDoctorDetailsRoute _fromState(GoRouterState state) =>
      PatientDoctorDetailsRoute($extra: state.extra as DoctorModel);

  PatientDoctorDetailsRoute get _self => this as PatientDoctorDetailsRoute;

  @override
  String get location => GoRouteData.$location('/patientDoctorDetails');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $selectDateRoute => GoRouteData.$route(
  path: '/selectDate',
  hasOverriddenOnExit: false,
  factory: $SelectDateRoute._fromState,
);

mixin $SelectDateRoute on GoRouteData {
  static SelectDateRoute _fromState(GoRouterState state) =>
      SelectDateRoute($extra: state.extra as SelectDateArgs);

  SelectDateRoute get _self => this as SelectDateRoute;

  @override
  String get location => GoRouteData.$location('/selectDate');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $editProfileRoute => GoRouteData.$route(
  path: '/editAProfile',
  hasOverriddenOnExit: false,
  factory: $EditProfileRoute._fromState,
);

mixin $EditProfileRoute on GoRouteData {
  static EditProfileRoute _fromState(GoRouterState state) =>
      const EditProfileRoute();

  @override
  String get location => GoRouteData.$location('/editAProfile');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $privacyPolicyRoute => GoRouteData.$route(
  path: '/privacyPolicy',
  hasOverriddenOnExit: false,
  factory: $PrivacyPolicyRoute._fromState,
);

mixin $PrivacyPolicyRoute on GoRouteData {
  static PrivacyPolicyRoute _fromState(GoRouterState state) =>
      const PrivacyPolicyRoute();

  @override
  String get location => GoRouteData.$location('/privacyPolicy');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
