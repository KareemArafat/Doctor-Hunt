import 'package:doctor_hunt/app/core/utils/get_it.dart';
import 'package:doctor_hunt/app/core/utils/shared_pref.dart';
import 'package:doctor_hunt/app/features/auth/data/repo/auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  SignupCubit() : super(SignupInitial());

  final AuthRepo authRepo = getIt<AuthRepo>();

  Future<void> signup({
    required String name,
    required String email,
    required String password,
    required bool isAdmin,
  }) async {
    if (state is SignupLoading) return;
    emit(SignupLoading());

    final result = await authRepo.signup(
      name: name,
      email: email,
      password: password,
      isAdmin: isAdmin,
    );

    result.fold(
      (l) => emit(SignupFailure(errorMessage: l.errorMessage)),
      (r) => emit(SignupSuccess()),
    );
  }

  Future<void> loginWithGoogle() async {
    if (state is SignupLoading) return;
    emit(SignupLoading());
    final result = await authRepo.signWithGoogle();
    await result.fold(
      (l) async => emit(SignupFailure(errorMessage: l.errorMessage)),
      (r) async {
        await SharedPref.setUserModel(r);
        emit(SignupSuccess(fromGoogle: true));
      },
    );
  }
}
