import 'package:cloud_firestore/cloud_firestore.dart';

class Todo {
  final String id;
  final String title;
  final String task;
  final int status;

  Todo({
    required this.id,
    required this.title,
    required this.task,
    required this.status,
  });

  factory Todo.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return Todo(
      id: doc.id,
      title: data['title'] ?? '',
      task: data['task'] ?? '',
      status: data['status'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {'title': title, 'task': task, 'status': status};
  }
}
