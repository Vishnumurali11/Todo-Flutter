import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_todo_app/Core/Utils/hive_helper.dart';
import 'package:flutter_todo_app/Core/Utils/network_helper.dart';
import 'package:flutter_todo_app/Core/Utils/ui_helper.dart';
import 'package:http/http.dart';
part 'add_edit_user_event.dart';
part 'add_edit_user_state.dart';

class AddEditUserBloc extends Bloc<AddEditUserEvent, AddEditUserState> {
  AddEditUserBloc() : super(AddEditUserInitial()) {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;
    on<AddEditUserEvent>((event, emit) {});
    on<RequestAddEditUserEvent>((event, emit) async {
      final noNetwork = await NetworkHelper.isNotConnected();
      if (noNetwork) {
        emit(AddEditUserError(error: 'No Network'));
        return;
      }
      try {
        final uid = await HiveHelper.read('uid');
        emit(AddEditUserLoading());
        if (event.id == '' || event.id == null) {
          await firestore.collection('todos').add({
            "title": event.title,
            "task": event.task,
            "status": event.status,
            "userId": uid,
            "createdAt": FieldValue.serverTimestamp(),
          });
          emit(AddEditUserSuccess(message: "Task added successfully"));
        } else {
          await firestore.collection('todos').doc(event.id).update({
            "title": event.title,
            "task": event.task,
            "status": event.status,
            "updatedAt": FieldValue.serverTimestamp(),
          });
          emit(AddEditUserSuccess(message: "Task updated successfully"));
        }
      } on ClientException {
        emit(AddEditUserError(error: 'Network Connection Interrupted'));
      } on SocketException {
        emit(AddEditUserError(error: 'Network Connection Interrupted'));
      } catch (e) {
        if (!isClosed) {
          emit(
            AddEditUserError(error: UiHelper.getMsgFromException(e.toString())),
          );
        }
      }
    });
  }
}
