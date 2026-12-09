// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);


	String get comment__1 => 'App';

	String get appName => 'Doctor Hunt';

	String get comment__2 => 'Onboarding';

	String get onboarding1Title => 'Find Trusted Doctors';

	String get onboarding2Title => 'Choose Best Doctors';

	String get onboarding3Title => 'Easy Appointments';

	String get onboardingDescription => 'Find trusted doctors near you, check their working hours, and book your appointment in a few taps.';

	String get next => 'Next';

	String get skip => 'Skip';

	String get getStarted => 'Get Started';

	String get comment__3 => 'Role Selection';

	String get chooseRoleTittle => 'Choose your role';

	String get chooseRoleDescription => 'The selected role determines the experience and available features.';

	String get patient => 'Patient';

	String get chooseRolePatientDescription => 'Find doctors, book appointments, and manage your medical records.';

	String get admin => 'Admin';

	String get chooseRoleAdminDescription => 'Manage doctors, appointments, users, and the platform.';

	String get comment__4 => 'Authentication';

	String get signupTittle => 'Join us to start searching';

	String get loginTittle => 'Welcome back';

	String get signDescription => 'Sign in to find doctors, book appointments, and keep track of your visits.';

	String get google => 'Google';

	String get name => 'Name';

	String get email => 'Email';

	String get password => 'Password';

	String get agreePrivacyPolicy => 'I agree with the Terms of Service & Privacy Policy';

	String get signup => 'Sign up';

	String get haveAccount => 'Have an account? Log in';

	String get login => 'Login';

	String get DoNotHaveAccount => 'Don’t have an account? Join us';

	String get adminLogin => 'Admin Login';

	String get adminLoginDescription => 'Sign in to access your admin dashboard';

	String get sendResetLink => 'Send Reset Link';

	String get resetLinkSentSuccessfully => 'Reset link sent successfully! Please check your email';

	String get comment__5 => 'Password Recovery';

	String get forgotPassword => 'Forgot Password';

	String get forgotPasswordDescription => 'Enter your email address and we\'ll send you a password reset link.';

	String get enterDigitsTittle => 'Enter 4 Digits Code';

	String get enterDigitsDescription => 'Enter the 4 digits code that you received on your email.';

	String get resetPasswordTittle => 'Reset Password';

	String get resetPasswordDescription => 'Set the new password for your account so you can login and access all the features.';

	String get newPassword => 'New Password';

	String get reEnterPassword => 'Re-enter Password';

	String get kContinue => 'Continue';

	String get updatePassword => 'Update Password';

	String get comment__6 => 'Doctors Management';

	String get doctors => 'Doctors';

	String get activeDoctors => 'Active Doctors';

	String get totalDoctors => 'Total Doctors';

	String get searchDoctors => 'Search doctors...';

	String get noDoctorsFound => 'No Doctors Found';

	String get noDoctorsFoundDescription => 'There are currently no doctors registered on Doctor Hunt. Add your first doctor to get started.';

	String get addDoctor => 'Add Doctor';

	String get createDoctor => 'Create Doctor';

	String get addPhoto => 'Add Photo';

	String get doctorName => 'Doctor Name';

	String get doctorNameExample => 'e.g. Dr. Ahmed Ali';

	String get medicalSpecialty => 'Medical Specialty';

	String get selectSpecialty => 'Select Specialty';

	String get editDoctor => 'Edit Doctor';

	String get tapPhotoToChange => 'Tap photo to change';

	String get specialty => 'Specialty';

	String get doctorStatus => 'Doctor Status';

	String get saveChanges => 'Save Changes';

	String get deleteDoctor => 'Delete Doctor';

	String get comment__7 => 'Admin Settings';

	String get settings => 'Settings';

	String get adminProfile => 'Admin Profile';

	String get adminProfileDescription => 'Edit super admin details & permissions';

	String get changePassword => 'Change Password';

	String get changePasswordDescription => 'Update master security credentials';

	String get appInformation => 'App Information';

	String get buildVersion => 'Build version';

	String get logout => 'Logout';

	String get logoutConfirmationTitle => 'Log out?';

	String get logoutConfirmationMessage => 'Are you sure you want to log out?';

	String get cancel => 'Cancel';

	String get yes => 'Yes';

	String get comment__8 => 'Profile';

	String get editProfile => 'Edit Profile';

	String get fullName => 'Full Name';

	String get emailAddress => 'Email Address';

	String get doctorDetails => 'Doctor Details';

	String get accountStatus => 'Account Status';

	String get active => 'Active';

	String get inactive => 'Inactive';

	String get administrator => 'Administrator';

	String get adminAccount => 'admin@doctorhunt.com';

	String get comment__9 => 'Validation & Messages';

	String get pleaseSelectSpecialty => 'Please select specialty';

	String get thisFieldIsRequired => 'This field is required';

	String get invalidName => 'Name must be at least 3 characters';

	String get invalidEmail => 'Please enter a valid email address';

	String get invalidPassword => 'Password must be at least 8 characters';

	String get youMustAgreeToThePrivacyPolicy => 'You must agree to the privacy policy';

	String get doctorAddedSuccessfully => 'Doctor added successfully!';

	String get doctorEditedSuccessfully => 'Doctor edited successfully!';

	String get doctorDeletedSuccessfully => 'Doctor deleted successfully!';

	String get profileEditedSuccessfully => 'Profile edited successfully!';

	String get comment__10 => 'Home';

	String get findYourDoctor => 'Find Your Doctor';

	String get popularDoctors => 'Popular Doctors';

	String get topRatedDoctors => 'Top Rated Doctors';

	String get seeAll => 'See all';

	String get findDoctors => 'Find Doctors';

	String get noPopularDoctors => 'No popular doctors available right now.';

	String get noTopRatedDoctors => 'No top rated doctors available right now.';

	String get noDoctorsAvailableForThisSpecialty => 'No doctors available for this specialty right now.';

	String get pleaseChooseRole => 'Please choose role';

	String get privacyPolicy => 'Privacy Policy';

	String get privacyPolicyTitle => 'Doctor Hunt App Privacy Policy';

	String get privacyPolicyDescription => 'We value your privacy and are committed to protecting your personal information. This Privacy Policy explains how we collect, use, store, and protect your data when you use the Doctor Hunt application. By using our app, you agree to the practices described in this policy.';

	String get privacyPolicyPoint1 => 'We collect personal information such as your name, email address, and other details necessary to provide our services.';

	String get privacyPolicyPoint2 => 'Your information is used to improve your experience, provide our services, and ensure the proper functionality of the application.';

	String get privacyPolicyPoint3 => 'We implement appropriate security measures to protect your personal information against unauthorized access, alteration, or disclosure.';

	String get privacyPolicyPoint4 => 'We do not sell or share your personal information with third parties, except when necessary to provide our services or comply with legal obligations.';

	String get privacyPolicyFooter => 'We may update this Privacy Policy from time to time. Any changes will be reflected on this page. We encourage you to review this policy regularly to stay informed about how we protect your privacy.';

	String get change => 'Change';

	String get currentPassword => 'Current Password';

	String get confirmPassword => 'Confirm Password';

	String get passwordChangedSuccessfully => 'Password changed successfully.';

	String get passwordsDoNotMatch => 'Passwords do not match.';

	String get favoriteDoctors => 'Favorite Doctors';

	String get noFavoriteDoctors => 'You haven\'t added any favorite doctors yet.';

	String get rating => 'Rating';

	String get consultationFee => 'Consultation Fee';

	String get manageAvailability => 'Manage Availability';

	String get reviews => 'Reviews';

	String get comment__11 => 'Doctor Availability';

	String get doctorAvailability => 'Doctor Availability';

	String get workingDays => 'Working Days';

	String get daysEnabled => 'days enabled';

	String get workingHours => 'Working Hours';

	String get startTime => 'Start Time';

	String get endTime => 'End Time';

	String get slotDuration => 'Slot Duration';

	String get minutes => 'Minutes';

	String get saveAvailability => 'Save Availability';

	String get invalidNumber => 'Invalid Number';

	String get comment__12 => 'Appointments';

	String get appointments => 'Appointments';

	String get upcoming => 'Upcoming';

	String get completed => 'Completed';

	String get cancelled => 'Cancelled';

	String get appointmentDate => 'Appointment date';

	String get appointmentTime => 'Appointment time';

	String get viewDetails => 'View Details';

	String get cancelAppointment => 'Cancel Appointment';

	String get rateDoctor => 'Rate Doctor';

	String get tapToRateYourVisit => 'Tap to rate your visit';

	String get thanksForRating => 'Thanks for rating!';

	String get rate => 'Rate';

	String get noAppointmentsFound => 'No appointments found';

	String get comment__13 => 'Patient Doctor Details';

	String get scheduleAndAvailability => 'Schedule & Availability';

	String get weeklyWorkingDaysAndHours => 'Weekly working days & shared hours';

	String get from => 'From';

	String get to => 'To';

	String get bookNow => 'Book Now';

	String get comment__14 => 'Select Date';

	String get selectDate => 'Select Date';

	String get chooseDate => 'Choose Date';

	String get noSlots => 'No slots';

	String get slots => 'slots';

	String get morning => 'Morning';

	String get afternoon => 'Afternoon';

	String get available => 'available';

	String get confirmAppointment => 'Confirm Appointment';

	String get appointmentBookedSuccessfully => 'Appointment booked successfully!';

	String get pleaseSelectTimeSlot => 'Please select a time slot';

	String get feeHint => 'e.g. \$20';

	String get edit => 'Edit';

	String get viewDoctorDetails => 'View Doctor Details';

	String get doctorDetailsUnavailable => 'Doctor details are unavailable right now. Please try again.';

	String get deleteDoctorConfirmationMessage => 'Are you sure you want to delete this doctor? This cannot be undone.';

	String get pleaseSelectWorkingDay => 'Please select at least one working day.';

	String get invalidTimeRange => 'End time must be after start time.';
}

extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'comment__1' => 'App',
			'appName' => 'Doctor Hunt',
			'comment__2' => 'Onboarding',
			'onboarding1Title' => 'Find Trusted Doctors',
			'onboarding2Title' => 'Choose Best Doctors',
			'onboarding3Title' => 'Easy Appointments',
			'onboardingDescription' => 'Find trusted doctors near you, check their working hours, and book your appointment in a few taps.',
			'next' => 'Next',
			'skip' => 'Skip',
			'getStarted' => 'Get Started',
			'comment__3' => 'Role Selection',
			'chooseRoleTittle' => 'Choose your role',
			'chooseRoleDescription' => 'The selected role determines the experience and available features.',
			'patient' => 'Patient',
			'chooseRolePatientDescription' => 'Find doctors, book appointments, and manage your medical records.',
			'admin' => 'Admin',
			'chooseRoleAdminDescription' => 'Manage doctors, appointments, users, and the platform.',
			'comment__4' => 'Authentication',
			'signupTittle' => 'Join us to start searching',
			'loginTittle' => 'Welcome back',
			'signDescription' => 'Sign in to find doctors, book appointments, and keep track of your visits.',
			'google' => 'Google',
			'name' => 'Name',
			'email' => 'Email',
			'password' => 'Password',
			'agreePrivacyPolicy' => 'I agree with the Terms of Service & Privacy Policy',
			'signup' => 'Sign up',
			'haveAccount' => 'Have an account? Log in',
			'login' => 'Login',
			'DoNotHaveAccount' => 'Don’t have an account? Join us',
			'adminLogin' => 'Admin Login',
			'adminLoginDescription' => 'Sign in to access your admin dashboard',
			'sendResetLink' => 'Send Reset Link',
			'resetLinkSentSuccessfully' => 'Reset link sent successfully! Please check your email',
			'comment__5' => 'Password Recovery',
			'forgotPassword' => 'Forgot Password',
			'forgotPasswordDescription' => 'Enter your email address and we\'ll send you a password reset link.',
			'enterDigitsTittle' => 'Enter 4 Digits Code',
			'enterDigitsDescription' => 'Enter the 4 digits code that you received on your email.',
			'resetPasswordTittle' => 'Reset Password',
			'resetPasswordDescription' => 'Set the new password for your account so you can login and access all the features.',
			'newPassword' => 'New Password',
			'reEnterPassword' => 'Re-enter Password',
			'kContinue' => 'Continue',
			'updatePassword' => 'Update Password',
			'comment__6' => 'Doctors Management',
			'doctors' => 'Doctors',
			'activeDoctors' => 'Active Doctors',
			'totalDoctors' => 'Total Doctors',
			'searchDoctors' => 'Search doctors...',
			'noDoctorsFound' => 'No Doctors Found',
			'noDoctorsFoundDescription' => 'There are currently no doctors registered on Doctor Hunt. Add your first doctor to get started.',
			'addDoctor' => 'Add Doctor',
			'createDoctor' => 'Create Doctor',
			'addPhoto' => 'Add Photo',
			'doctorName' => 'Doctor Name',
			'doctorNameExample' => 'e.g. Dr. Ahmed Ali',
			'medicalSpecialty' => 'Medical Specialty',
			'selectSpecialty' => 'Select Specialty',
			'editDoctor' => 'Edit Doctor',
			'tapPhotoToChange' => 'Tap photo to change',
			'specialty' => 'Specialty',
			'doctorStatus' => 'Doctor Status',
			'saveChanges' => 'Save Changes',
			'deleteDoctor' => 'Delete Doctor',
			'comment__7' => 'Admin Settings',
			'settings' => 'Settings',
			'adminProfile' => 'Admin Profile',
			'adminProfileDescription' => 'Edit super admin details & permissions',
			'changePassword' => 'Change Password',
			'changePasswordDescription' => 'Update master security credentials',
			'appInformation' => 'App Information',
			'buildVersion' => 'Build version',
			'logout' => 'Logout',
			'logoutConfirmationTitle' => 'Log out?',
			'logoutConfirmationMessage' => 'Are you sure you want to log out?',
			'cancel' => 'Cancel',
			'yes' => 'Yes',
			'comment__8' => 'Profile',
			'editProfile' => 'Edit Profile',
			'fullName' => 'Full Name',
			'emailAddress' => 'Email Address',
			'doctorDetails' => 'Doctor Details',
			'accountStatus' => 'Account Status',
			'active' => 'Active',
			'inactive' => 'Inactive',
			'administrator' => 'Administrator',
			'adminAccount' => 'admin@doctorhunt.com',
			'comment__9' => 'Validation & Messages',
			'pleaseSelectSpecialty' => 'Please select specialty',
			'thisFieldIsRequired' => 'This field is required',
			'invalidName' => 'Name must be at least 3 characters',
			'invalidEmail' => 'Please enter a valid email address',
			'invalidPassword' => 'Password must be at least 8 characters',
			'youMustAgreeToThePrivacyPolicy' => 'You must agree to the privacy policy',
			'doctorAddedSuccessfully' => 'Doctor added successfully!',
			'doctorEditedSuccessfully' => 'Doctor edited successfully!',
			'doctorDeletedSuccessfully' => 'Doctor deleted successfully!',
			'profileEditedSuccessfully' => 'Profile edited successfully!',
			'comment__10' => 'Home',
			'findYourDoctor' => 'Find Your Doctor',
			'popularDoctors' => 'Popular Doctors',
			'topRatedDoctors' => 'Top Rated Doctors',
			'seeAll' => 'See all',
			'findDoctors' => 'Find Doctors',
			'noPopularDoctors' => 'No popular doctors available right now.',
			'noTopRatedDoctors' => 'No top rated doctors available right now.',
			'noDoctorsAvailableForThisSpecialty' => 'No doctors available for this specialty right now.',
			'pleaseChooseRole' => 'Please choose role',
			'privacyPolicy' => 'Privacy Policy',
			'privacyPolicyTitle' => 'Doctor Hunt App Privacy Policy',
			'privacyPolicyDescription' => 'We value your privacy and are committed to protecting your personal information. This Privacy Policy explains how we collect, use, store, and protect your data when you use the Doctor Hunt application. By using our app, you agree to the practices described in this policy.',
			'privacyPolicyPoint1' => 'We collect personal information such as your name, email address, and other details necessary to provide our services.',
			'privacyPolicyPoint2' => 'Your information is used to improve your experience, provide our services, and ensure the proper functionality of the application.',
			'privacyPolicyPoint3' => 'We implement appropriate security measures to protect your personal information against unauthorized access, alteration, or disclosure.',
			'privacyPolicyPoint4' => 'We do not sell or share your personal information with third parties, except when necessary to provide our services or comply with legal obligations.',
			'privacyPolicyFooter' => 'We may update this Privacy Policy from time to time. Any changes will be reflected on this page. We encourage you to review this policy regularly to stay informed about how we protect your privacy.',
			'change' => 'Change',
			'currentPassword' => 'Current Password',
			'confirmPassword' => 'Confirm Password',
			'passwordChangedSuccessfully' => 'Password changed successfully.',
			'passwordsDoNotMatch' => 'Passwords do not match.',
			'favoriteDoctors' => 'Favorite Doctors',
			'noFavoriteDoctors' => 'You haven\'t added any favorite doctors yet.',
			'rating' => 'Rating',
			'consultationFee' => 'Consultation Fee',
			'manageAvailability' => 'Manage Availability',
			'reviews' => 'Reviews',
			'comment__11' => 'Doctor Availability',
			'doctorAvailability' => 'Doctor Availability',
			'workingDays' => 'Working Days',
			'daysEnabled' => 'days enabled',
			'workingHours' => 'Working Hours',
			'startTime' => 'Start Time',
			'endTime' => 'End Time',
			'slotDuration' => 'Slot Duration',
			'minutes' => 'Minutes',
			'saveAvailability' => 'Save Availability',
			'invalidNumber' => 'Invalid Number',
			'comment__12' => 'Appointments',
			'appointments' => 'Appointments',
			'upcoming' => 'Upcoming',
			'completed' => 'Completed',
			'cancelled' => 'Cancelled',
			'appointmentDate' => 'Appointment date',
			'appointmentTime' => 'Appointment time',
			'viewDetails' => 'View Details',
			'cancelAppointment' => 'Cancel Appointment',
			'rateDoctor' => 'Rate Doctor',
			'tapToRateYourVisit' => 'Tap to rate your visit',
			'thanksForRating' => 'Thanks for rating!',
			'rate' => 'Rate',
			'noAppointmentsFound' => 'No appointments found',
			'comment__13' => 'Patient Doctor Details',
			'scheduleAndAvailability' => 'Schedule & Availability',
			'weeklyWorkingDaysAndHours' => 'Weekly working days & shared hours',
			'from' => 'From',
			'to' => 'To',
			'bookNow' => 'Book Now',
			'comment__14' => 'Select Date',
			'selectDate' => 'Select Date',
			'chooseDate' => 'Choose Date',
			'noSlots' => 'No slots',
			'slots' => 'slots',
			'morning' => 'Morning',
			'afternoon' => 'Afternoon',
			'available' => 'available',
			'confirmAppointment' => 'Confirm Appointment',
			'appointmentBookedSuccessfully' => 'Appointment booked successfully!',
			'pleaseSelectTimeSlot' => 'Please select a time slot',
			'feeHint' => 'e.g. \$20',
			'edit' => 'Edit',
			'viewDoctorDetails' => 'View Doctor Details',
			'doctorDetailsUnavailable' => 'Doctor details are unavailable right now. Please try again.',
			'deleteDoctorConfirmationMessage' => 'Are you sure you want to delete this doctor? This cannot be undone.',
			'pleaseSelectWorkingDay' => 'Please select at least one working day.',
			'invalidTimeRange' => 'End time must be after start time.',
			_ => null,
		};
	}
}
