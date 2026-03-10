import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todo_app/Core/Utils/hive_helper.dart';
import 'package:flutter_todo_app/Core/Utils/network_helper.dart';
import 'package:flutter_todo_app/Core/Utils/ui_helper.dart';
import 'package:flutter_todo_app/Features/Manage%20Users/Model/todo_list_model.dart';

part 'todo_lists_state.dart';

class TodoListsCubit extends Cubit<TodoListsState> {
  TodoListsCubit() : super(TodoListsInitial());
  Future<void> fetchTodos() async {
    final noNetwork = await NetworkHelper.isNotConnected();
    if (noNetwork) {
      emit(TodoListsError(error: 'No Network'));
    } else {
      try {
        emit(TodoListsLoading());

        final uid = await HiveHelper.read('uid');
        // if (uid == null) {
        //   emit(TodoListsError(error: 'User not logged in'));
        //   return;
        // }

        final querySnapshot = await FirebaseFirestore.instance
            .collection('todos')
            .where('userId', isEqualTo: uid)
            .get();

        final todos = querySnapshot.docs
            .map((doc) => Todo.fromDocument(doc))
            .toList();

        if (todos.isNotEmpty) {
          emit(TodoListsLoaded(todos));
        } else {
          emit(TodoListsError(error: 'No tasks found'));
        }
      } on SocketException {
        emit(TodoListsError(error: 'Network Connection Interrupted'));
      } catch (e) {
        if (!isClosed) {
          emit(
            TodoListsError(error: UiHelper.getMsgFromException(e.toString())),
          );
        }
      }
    }
  }

  Future<void> deleteTodo(String id) async {
    try {
      await FirebaseFirestore.instance.collection('todos').doc(id).delete();
      if (state is TodoListsLoaded) {
        final currentTodos = (state as TodoListsLoaded).todoList;
        final updatedTodos = currentTodos
            .where((todo) => todo.id != id)
            .toList();
        emit(TodoListsLoaded(updatedTodos));
      }
    } catch (e) {
      UiHelper.showToast("Failed to delete task: ${e.toString()}");
    }
  }
}
