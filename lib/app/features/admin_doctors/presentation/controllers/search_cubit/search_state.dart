part of 'search_cubit.dart';

sealed class AdminSearchState {}

final class AdminSearchInitial extends AdminSearchState {}

final class AdminSearchActive extends AdminSearchState {
  final String query;
  AdminSearchActive({required this.query});
}
