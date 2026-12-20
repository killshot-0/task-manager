import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../data/task_data.dart';
import './widgets/task_tile.dart';

class TaskListScreen extends StatefulWidget{
  const TaskListScreen({super.key, this.completed = false});

  final bool completed;

  @override 
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen>{
  void _refresh() => setState((){});

  Future<void> _openAddScreen() async {
    await context.push('/tasks/add');
    _refresh();
  }

  Future<void> _openEditScreen(Task task) async {
    await context.push('/tasks/${task.id}/edit');
    _refresh();
  }

  void _toggle(Task task){
    setState(() => tasks.toggleCompleted(task.id));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(task.isCompleted ? "Task Completed": "Task Pending"),
      )
    );
  }

  Future<void> _confirmDelete(Task task) async{
    final confirmed = await showDialog<bool>(
      context: context, 
      builder: (context) => AlertDialog(
        title: const Text('Delete Task?'),
        content: Text('"${task.title}" will be deleted permanentely!'),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(context, true), 
            child: const Text('Delete')
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, false), 
            child: const Text("Cancel")
          )
        ]
      )
    );

    if(confirmed != true || !mounted) return;
    setState(() => tasks.deleteTask(task.id));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Task Deleted!')
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    final task = widget.completed ? tasks.completed : tasks.all;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.completed ? 'Completed' : 'Tasks'),
      ),

      body: Stack(
        children: [
          Positioned.fill(
            child: task.isEmpty
              ? Center(
                child: Text(
                  widget.completed ? 'No Completed Tasks' : 'No Tasks. Please Add Tasks',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              )
              : ListView.builder(
                // padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                itemCount: task.length,
                itemBuilder: (context, index) {
                  final task1 = task[index];
                  return TaskTile(
                    key: ValueKey(task1.id),
                    task: task1, 
                    onToggle: () => _toggle(task1), 
                    onTap: () => _openEditScreen(task1), 
                    onDelete: () => _confirmDelete(task1),
                  );
                },
              )
          ),

          Align(
            alignment: task.isEmpty
                ? const Alignment(0, 0.25)
                : Alignment.bottomRight,
            child: Padding(
              padding: EdgeInsets.all(task.isEmpty ? 0 : 16),
              child: FloatingActionButton(
                onPressed: _openAddScreen,
                child: const Icon(Icons.add),
              ),
            ),
          ),
        ],
      ),
    );
  }
}