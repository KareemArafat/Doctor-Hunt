import 'dart:async';

import 'package:doctor_hunt/app/core/utils/get_it.dart';
import 'package:doctor_hunt/app/features/patient_home/data/repo/home_repo.dart';
import 'package:doctor_hunt/app/shared/models/doctor_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());

  final HomeRepo homeRepo = getIt<HomeRepo>();

  Timer? _debounce;
  List<DoctorModel> _allDoctors = [];

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }

  Future<void> searchDoctors(String query) async {
    _debounce?.cancel();

    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty) {
      emit(SearchInitial());
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 350), () async {
      emit(SearchLoading());

      if (_allDoctors.isEmpty) {
        final result = await homeRepo.getAllActiveDoctors();
        if (isClosed) return;

        final doctors = result.fold<List<DoctorModel>?>(
          (error) {
            emit(SearchFailure(message: error.errorMessage));
            return null;
          },
          (doctorsList) => doctorsList,
        );
        if (doctors == null) return;
        _allDoctors = doctors;
      }

      if (isClosed) return;
      emit(
        SearchSuccess(
          doctorsList: _filter(trimmedQuery),
          query: trimmedQuery,
        ),
      );
    });
  }

  List<DoctorModel> _filter(String query) {
    final normalizedQuery = query.toLowerCase();
    return _allDoctors
        .where(
          (doctor) =>
              doctor.name.toLowerCase().contains(normalizedQuery) ||
              doctor.specialty.toLowerCase().contains(normalizedQuery),
        )
        .toList();
  }
}
