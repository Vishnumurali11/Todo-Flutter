import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'view_password_state.dart';

class ViewPasswordCubit extends Cubit<bool> {
  ViewPasswordCubit() : super(true);
  void togglePassword() {
    emit(!state);
  }
}
