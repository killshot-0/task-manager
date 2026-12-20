import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../data/task_data.dart';
import './widgets/task_form.dart';

class AddTaskScreen extends StatelessWidget{
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Task'),
      ),
      body: TaskForm(
        onSubmit: (title, description)async {
          tasks.addTask(title: title, description: description);
          if(!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Task created'),
            )
          );
          context.pop();
        }
      )
    );
  }
}