import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/show_all_tasks/controller/task_provider.dart';


class CustomTaskItem extends StatelessWidget {
  final int index;

  const CustomTaskItem({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (BuildContext context, TaskProvider value,_) {
      final todo= value.taskList;
        return  Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Checkbox(value:todo[index].status, onChanged: (_){
                todo[index].status =value.isCheck(index);
              }),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _textItem(txt: todo[index].title.toString(),status: todo[index].status),
                  _textItem(txt: todo[index].time.toString(),status: todo[index].status),
                ],
              ),
            ],
          ),
        );
      },

    );
  }

  Widget _textItem({required String txt, required bool status}) {
    return Text(
     txt,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        decoration: status ? TextDecoration.lineThrough : null,
        color: status ? Colors.grey : null,
      ),
    );
  }
}
