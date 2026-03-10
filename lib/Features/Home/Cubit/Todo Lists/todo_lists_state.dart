part of 'todo_lists_cubit.dart';

@immutable
sealed class TodoListsState {}

final class TodoListsInitial extends TodoListsState {}

class TodoListsLoading extends TodoListsState {}

class TodoListsLoaded extends TodoListsState {
  final List<Todo> todoList;

  TodoListsLoaded(this.todoList);
}

class TodoListsError extends TodoListsState {
  final String error;

  TodoListsError({required this.error});
}
