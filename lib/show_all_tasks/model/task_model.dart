class TaskModel {
  int id;
  String title;
  String category;
  DateTime time;
  bool status;

  TaskModel({
    required this.id,
    required this.title,
    required this.category,
    required this.time,
    required this.status,
  });
}

