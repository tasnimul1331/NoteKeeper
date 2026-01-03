enum Priority { low, medium, high }
class NotesModel {
  String title;
  Priority priority;
  bool isDone;

  NotesModel({
    required this.title,
    this.priority = Priority.medium, 
    this.isDone = false,
  });
  void toggleDone() {
    isDone = !isDone;
  }
}
