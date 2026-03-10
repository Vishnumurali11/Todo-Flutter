part of 'login_bloc.dart';

@immutable
sealed class LoginEvent {}

final class RequestLoginEvent extends LoginEvent {
  final String email;
  final String password;

  RequestLoginEvent({required this.email, required this.password});
}
