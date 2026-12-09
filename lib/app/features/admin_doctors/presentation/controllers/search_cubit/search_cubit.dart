import 'package:doctor_hunt/app/shared/models/doctor_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'search_state.dart';

class AdminSearchCubit extends Cubit<AdminSearchState> {
  AdminSearchCubit() : super(AdminSearchInitial());

  bool get isSearching => state is AdminSearchActive;

  void searchDoctors(String query) {
    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty) {
      emit(AdminSearchInitial());
      return;
    }
    emit(AdminSearchActive(query: trimmedQuery));
  }

  void clear() {
    if (state is AdminSearchInitial) return;
    emit(AdminSearchInitial());
  }

  List<DoctorModel> visibleDoctors(List<DoctorModel> doctorsList) {
    final currentState = state;
    final normalizedQuery = currentState is AdminSearchActive
        ? currentState.query.toLowerCase()
        : '';

    final filteredDoctors = normalizedQuery.isEmpty
        ? List<DoctorModel>.from(doctorsList)
        : doctorsList
              .where(
                (doctor) =>
                    doctor.name.toLowerCase().contains(normalizedQuery) ||
                    doctor.specialty.toLowerCase().contains(normalizedQuery),
              )
              .toList();

    filteredDoctors.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return filteredDoctors;
  }
}
