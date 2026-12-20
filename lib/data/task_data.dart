class Task{
  Task({
    required this.id,
    required this.title,
    this.description,
    this.isCompleted=false,
  });

  final String id;
  String title;
  String? description;
  bool isCompleted;
}

class Tasks{
  final List<Task> _tasks = [
    Task(id: '1', title: 'Do the next Flutter Assignment', description: ''),
    Task(id: '2', title: 'Finish Flutter Course', isCompleted: true),
  ];

  int _nextId = 3;

  List<Task> get all => List.unmodifiable(_tasks);    //returns a read-only copy of the list inside
  List<Task> get completed => List.unmodifiable(_tasks.where((task) => task.isCompleted));        // returns a filtered readonly copy of the list

  Task? findById(String id){
    for(final task in _tasks){
      if(task.id == id) return task;
    }

    return null;
  }

  void addTask({required String title, String? description}){
    _tasks.add(Task(id: '${_nextId++}', title: title,));
  }

  void updateTas(String id, {String? title, String? description}){
    final task = findById(id);
    if(task == null) return;
    if(title != null) task.title = title;
    if(description != null) task.description = description;
  }

  void toggleCompleted(String id){
    final task = findById(id);
    if(task != null) task.isCompleted = !task.isCompleted;
  }

  void deleteTask(String id) => _tasks.removeWhere((task) => task.id == id);
}


final tasks = Tasks();