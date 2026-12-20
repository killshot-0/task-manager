import 'package:material_ui/material_ui.dart';
import '../../../data/task_data.dart';

class TaskTile extends StatelessWidget{
  const TaskTile({super.key, required this.task, required this.onToggle, required this.onTap, required this.onDelete});

  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final description = task.description?.trim() ?? '';
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: Checkbox(
          value: task.isCompleted, 
          onChanged: (_) => onToggle(),
        ),
        title: Text(
          task.title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            decoration: task.isCompleted ? TextDecoration.lineThrough : null,
            color: task.isCompleted ? Theme.of(context).colorScheme.onSurfaceVariant : null
          )
        ),
        subtitle: description.isEmpty
                ? null
                : Text(
                    description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
        trailing: IconButton(
          onPressed: onDelete, 
          icon: const Icon(Icons.delete_outline),
        ),
      ),
    );
  }
}