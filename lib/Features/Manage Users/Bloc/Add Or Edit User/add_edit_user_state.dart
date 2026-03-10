part of 'add_edit_user_bloc.dart';

@immutable
sealed class AddEditUserState {}

final class AddEditUserInitial extends AddEditUserState {}

final class AddEditUserLoading extends AddEditUserState {}

final class AddEditUserSuccess extends AddEditUserState {
  final String message;
  AddEditUserSuccess({required this.message});
}

final class AddEditUserError extends AddEditUserState {
  final String error;

  AddEditUserError({required this.error});
}
