import 'package:flutter/cupertino.dart';
import 'package:todo/show_all_tasks/model/task_model.dart';

class TaskProvider extends ChangeNotifier{
 List<TaskModel> taskList = [];


  void addTask(String title, String category, DateTime time, {bool status = false}) {

    int newId = taskList.isEmpty ? 1 : taskList.map((t) => t.id).reduce((a, b) => a > b ? a : b) + 1;

    final newTodo = TaskModel(
      id: newId,
      title: title,
      category: category,
      time: time,
      status: status,
    );

    taskList.add(newTodo);
    notifyListeners(); // UI will update
  }
bool  isCheck(int index){
    taskList[index].status=!taskList[index].status;
    notifyListeners();
    return taskList[index].status;
  }

}

