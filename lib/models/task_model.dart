class Task {
  String id;
  String title;
  bool completed;

  Task({
    required this.id,
    required this.title,
    this.completed = false, // default completed value
  });

  void toggle() {
    completed = !completed;
  }
}
