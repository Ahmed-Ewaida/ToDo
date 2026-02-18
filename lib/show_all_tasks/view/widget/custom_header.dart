import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/show_all_tasks/controller/task_provider.dart';


class CustomHeader extends StatelessWidget {
  const CustomHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: 200,
          height:100,
          child: ListTile(
            title:Text("Tasks",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
            subtitle: Text("${DateTime.now().day} October",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w400),),
          ),
        ),
        FloatingActionButton(onPressed: (){
         _showAddTaskDialog(context);
        },
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(50)
          ),
          child: Icon(Icons.add,size: 24,color: Colors.white,fontWeight: FontWeight.bold,),
        )

      ],);
  }
  void _showAddTaskDialog(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final titleController = TextEditingController();
    final categoryController = TextEditingController();
    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text('Add New Task'),
              content: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: titleController,
                        decoration: InputDecoration(labelText: 'Title'),
                        validator: (value) => value!.isEmpty ? 'Enter title' : null,
                      ),
                      TextFormField(
                        controller: categoryController,
                        decoration: InputDecoration(labelText: 'Category'),
                        validator: (value) => value!.isEmpty ? 'Enter category' : null,
                      ),
                      SizedBox(height: 10),
                      InkWell(
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: selectedDate,
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (date != null) {
                            setState(() {
                              selectedDate = date;
                            });
                          }
                        },
                        child: InputDecorator(
                          decoration: InputDecoration(
                            labelText: 'Date',
                            suffixIcon: Icon(Icons.calendar_today),
                          ),
                          child: Text(
                            '${selectedDate.toLocal()}'.split(' ')[0],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      Provider.of<TaskProvider>(context, listen: false).addTask(
                        titleController.text,
                        categoryController.text,
                        selectedDate,
                      );
                      Navigator.pop(ctx);
                    }
                  },
                  child: Text('Add'),
                ),
              ],
            );
          },
        );
      },
    );
  }

}
