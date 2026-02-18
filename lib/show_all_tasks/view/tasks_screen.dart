import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/show_all_tasks/controller/task_provider.dart';
import 'package:todo/show_all_tasks/view/widget/custom_header.dart';
import 'package:todo/show_all_tasks/view/widget/custom_task_item.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            CustomHeader(),
            Expanded(
              child: Consumer<TaskProvider>(
                builder: (BuildContext context, value, _) {
                  return value.taskList.isEmpty
                      ? Center(
                          child: Text(
                            " No Tasks ",
                            style: TextStyle(fontSize: 20),
                          ),
                        )
                      : ListView.builder(
                          itemBuilder: (context, index) {
                            return CustomTaskItem(index: index);
                          },
                          itemCount: value.taskList.length,
                        );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
