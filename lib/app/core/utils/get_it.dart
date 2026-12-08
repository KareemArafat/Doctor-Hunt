import 'package:doctor_hunt/app/features/admin_doctors/data/repo/admin_repo.dart';
import 'package:doctor_hunt/app/features/admin_doctors/data/repo/admin_repo_imp.dart';
import 'package:doctor_hunt/app/features/admin_doctors/data/service/firebase_admin_service.dart';
import 'package:doctor_hunt/app/features/appointments/data/repo/appointments_repo.dart';
import 'package:doctor_hunt/app/features/appointments/data/repo/appointments_repo_imp.dart';
import 'package:doctor_hunt/app/features/appointments/data/service/firebase_appointments_service.dart';
import 'package:doctor_hunt/app/features/auth/data/repo/auth_repo.dart';
import 'package:doctor_hunt/app/features/auth/data/repo/auth_repo_imp.dart';
import 'package:doctor_hunt/app/features/auth/data/service/firebase_auth_service.dart';
import 'package:doctor_hunt/app/features/favorite/data/repo/fav_repo.dart';
import 'package:doctor_hunt/app/features/favorite/data/repo/fav_repo_imp.dart';
import 'package:doctor_hunt/app/features/favorite/data/service/firebase_fav_service.dart';
import 'package:doctor_hunt/app/features/patient_home/data/repo/home_repo.dart';
import 'package:doctor_hunt/app/features/patient_home/data/repo/home_repo_imp.dart';
import 'package:doctor_hunt/app/features/patient_home/data/service/firebase_home_service.dart';
import 'package:doctor_hunt/app/features/review/data/repo/review_repo.dart';
import 'package:doctor_hunt/app/features/review/data/repo/review_repo_imp.dart';
import 'package:doctor_hunt/app/features/review/data/service/firebase_review_service.dart';
import 'package:doctor_hunt/app/features/settings/data/repo/settings_repo.dart';
import 'package:doctor_hunt/app/features/settings/data/repo/settings_repo_imp.dart';
import 'package:doctor_hunt/app/features/settings/data/service/firebase_settings_service.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupGetIt() {
  getIt.registerLazySingleton(() => FirebaseAuthService());
  getIt.registerLazySingleton(() => FirebaseAdminService());
  getIt.registerLazySingleton(() => FirebaseHomeService());
  getIt.registerLazySingleton(() => FirebaseSettingsService());
  getIt.registerLazySingleton(() => FirebaseFavService());
  getIt.registerLazySingleton(() => FirebaseAppointmentsService());
  getIt.registerLazySingleton(() => FirebaseReviewService());

  getIt.registerLazySingleton<AuthRepo>(
    () => AuthRepoImp(firebaseAuthService: getIt()),
  );
  getIt.registerLazySingleton<AdminRepo>(
    () => AdminRepoImp(firebaseAdminService: getIt()),
  );
  getIt.registerLazySingleton<HomeRepo>(
    () => HomeRepoImp(firebaseHomeService: getIt()),
  );
  getIt.registerLazySingleton<SettingsRepo>(
    () => SettingsRepoImp(firebaseSettingsService: getIt()),
  );
  getIt.registerLazySingleton<FavRepo>(
    () => FavRepoImp(firebaseFavService: getIt()),
  );
  getIt.registerLazySingleton<AppointmentsRepo>(
    () => AppointmentsRepoImp(firebaseAppointmentsService: getIt()),
  );
  getIt.registerLazySingleton<ReviewRepo>(
    () => ReviewRepoImp(firebaseReviewService: getIt()),
  );
}
