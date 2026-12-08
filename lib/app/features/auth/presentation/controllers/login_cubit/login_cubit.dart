import 'package:doctor_hunt/app/core/utils/get_it.dart';
import 'package:doctor_hunt/app/core/utils/shared_pref.dart';
import 'package:doctor_hunt/app/features/auth/data/repo/auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());
  final AuthRepo authRepo = getIt<AuthRepo>();

  Future<void> login({
    required String email,
    required String password,
    required bool isAdmin,
  }) async {
    if (state is LoginLoading) return;
    emit(LoginLoading());
    final result = await authRepo.login(
      email: email,
      password: password,
      isAdmin: isAdmin,
    );
    result.fold((l) => emit(LoginFailure(errorMessage: l.errorMessage)), (
      r,
    ) async {
      await SharedPref.setUserModel(r);
      await SharedPref.setOnboarding();
      emit(LoginSuccess());
    });
  }

  Future<void> loginWithGoogle() async {
    if (state is LoginLoading) return;
    emit(LoginLoading());
    final result = await authRepo.signWithGoogle();
    result.fold((l) => emit(LoginFailure(errorMessage: l.errorMessage)), (
      r,
    ) async {
      await SharedPref.setUserModel(r);
      await SharedPref.setOnboarding();
      emit(LoginSuccess());
    });
  }
}
