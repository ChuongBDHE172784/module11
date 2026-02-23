/// Model đại diện cho một task trong ứng dụng Todo.
class Task {
  final String title;
  bool isCompleted;

  Task({
    required this.title,
    this.isCompleted = false,
  });

  void toggleComplete() {
    isCompleted = !isCompleted;
  }
}
