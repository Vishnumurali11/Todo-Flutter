part of 'sign_up_bloc.dart';

@immutable
sealed class SignUpEvent {}

final class RequestSignUpEvent extends SignUpEvent {
  final String email;
  final String password;

  RequestSignUpEvent({required this.email, required this.password});
}
