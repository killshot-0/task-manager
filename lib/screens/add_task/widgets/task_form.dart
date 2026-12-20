import 'package:material_ui/material_ui.dart';

class TaskForm extends StatefulWidget{
  const TaskForm({super.key, required this.onSubmit, this.initialTitle='', this.initialDescription=''});

  final String initialTitle;
  final String? initialDescription;
  final Future<void> Function(String title, String description) onSubmit;

  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm>{
  final _formkey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final  TextEditingController _descriptionController;
  bool _isSubmitting = false;

  @override 
  void initState(){
    super.initState();
    _titleController = TextEditingController(text: widget.initialTitle)
    ..addListener(onChange);
    _descriptionController = TextEditingController(text: widget.initialDescription);
  }

  @override
  void dispose(){
    _titleController.dispose();
    _descriptionController.dispose();

    super.dispose();
  }

  void onChange() => setState(() {});

  bool get _canSubmit => !_isSubmitting && _titleController.text.trim().isNotEmpty;

  Future<void> _submit() async {
    if(_isSubmitting) return;
    if(!_formkey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);
    await widget.onSubmit(
      _titleController.text.trim(),
      _descriptionController.text.trim()
    );

    if(mounted) setState(() => _isSubmitting = true);
  }

  Future<void> _reset() async {
    if(_isSubmitting) return;
    final confirmReset = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset'),
        content: const Text('Every field will be wiped!'),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(context, true), 
            child: const Text('Reset')
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, false), 
            child: const Text('Cancel')
          )
        ],
      )
    );

    if(confirmReset != true || !mounted) return;
    _titleController.clear();
    _descriptionController.clear();
    _formkey.currentState?.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formkey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            controller: _titleController,
            enabled: !_isSubmitting,
            maxLength: 60,
            decoration: const InputDecoration(
              labelText: 'Title',
              border: OutlineInputBorder(), 
            ),
            validator: (value){
               if(value == null || value.trim().isEmpty) return 'Title Required';

               return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _descriptionController,
            enabled: !_isSubmitting,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Description',
              alignLabelWithHint: true,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              FilledButton(
                onPressed: _canSubmit ? _submit : null, 
                child: _isSubmitting 
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    :  Text('Save task')
              ),
              const SizedBox(width: 10), 
              TextButton(
                onPressed: _isSubmitting ? null : _reset, 
                child: Text('Reset')
              )
            ],
          )
        ],
      ),
    );
  }
}