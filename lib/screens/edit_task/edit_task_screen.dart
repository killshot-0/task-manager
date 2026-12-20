import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../data/task_data.dart';
import '../add_task/widgets/task_form.dart';

class EditTaskScreen extends StatelessWidget{
  const EditTaskScreen({super.key, required this.taskId});

  final String taskId;

  @override
  Widget build(BuildContext context) {
    final task1 = tasks.findById(taskId);

    return Scaffold(
      appBar: AppBar(title: Text('Edit Task')),
      body: task1 == null 
          ? const Center(child: Text("Task not found!"),)
          : TaskForm(
            initialTitle: task1.title,
            initialDescription: task1.description,
            onSubmit: (title, description) async {
                await Future.delayed(const Duration(milliseconds: 600));
                tasks.updateTas(task1.id, title: title, description: description);
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Task updated')),
                );
                context.pop();
              },
            )
    );
  }
}