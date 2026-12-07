import 'package:doctor_hunt/app/core/utils/shared_pref.dart';
import 'package:doctor_hunt/app/features/auth/data/models/user_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'user_model_state.dart';

class UserModelCubit extends Cubit<UserModelState> {
  UserModelCubit() : super(UserModelInitial());

  UserModel userModel = UserModel(id: '', name: '', email: '', isAdmin: false);

  Future<void> getUserModel() async {
    if (state is UserModelLoading) return;
    emit(UserModelLoading());
    userModel = await SharedPref.getUserModel();
    emit(UserModelSuccess());
  }

  void clearUserModel() {
    userModel = UserModel(id: '', name: '', email: '', isAdmin: false);
    emit(UserModelInitial());
  }
}
