part of 'add_edit_user_bloc.dart';

@immutable
sealed class AddEditUserEvent {}

final class RequestAddEditUserEvent extends AddEditUserEvent {
  final String title;
  final String task;
  final int status;
  final String? id;

  RequestAddEditUserEvent({
    required this.title,
    required this.task,
    required this.status,
    this.id,
  });
}
