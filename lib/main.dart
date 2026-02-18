import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/show_all_tasks/controller/task_provider.dart';
import 'package:todo/show_all_tasks/view/tasks_screen.dart';

void main(){
 runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) {
        return TaskProvider();
      },
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: TasksScreen(),
      ),
    );
  }
}
