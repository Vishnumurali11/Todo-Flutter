import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'radio_button_state.dart';

class RadioButtonCubit extends Cubit<int> {
  RadioButtonCubit() : super(0);
  void selectVehicle(int index) {
    emit(index);
  }
}
