import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/routine.dart';
import '../providers/routine_provider.dart';
import '../providers/category_provider.dart';

class EditRoutineScreen extends StatefulWidget {
  static const route = '/edit-routine';
  const EditRoutineScreen({super.key});

  @override
  State<EditRoutineScreen> createState() => _EditRoutineScreenState();
}

class _EditRoutineScreenState extends State<EditRoutineScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  DateTime _time = DateTime.now();
  int? _categoryId;
  Routine? _editing;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arg = ModalRoute.of(context)!.settings.arguments;
    if (arg is Routine && _editing == null) {
      _editing = arg;
      _titleCtrl.text = arg.title;
      _time = arg.time;
      _categoryId = arg.categoryId;
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime() async {
    final d = await showDatePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      initialDate: _time,
    );
    if (d == null) return;
    final t = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(_time));
    if (t == null) return;
    setState(() {
      _time = DateTime(d.year, d.month, d.day, t.hour, t.minute);
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final rp = context.read<RoutineProvider>();
    final r = Routine(
      id: _editing?.id,
      title: _titleCtrl.text.trim(),
      time: _time,
      categoryId: _categoryId,
      userId: null,
      createdAt: _editing?.createdAt ?? DateTime.now(),
    );
    if (_editing == null) {
      await rp.add(r);
    } else {
      await rp.update(r);
    }
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final cp = context.watch<CategoryProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text(_editing == null ? 'Add Routine' : 'Edit Routine'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleCtrl,
              decoration: const InputDecoration(
                labelText: 'Title',
                hintText: 'e.g., Morning Run',
                border: OutlineInputBorder(),
              ),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Title required' : null,
            ),
            const SizedBox(height: 16),
            ListTile(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              tileColor: Theme.of(context).colorScheme.surfaceContainerHighest,
              title: const Text('Time'),
              subtitle: Text(_time.toString()),
              trailing: const Icon(Icons.schedule),
              onTap: _pickDateTime,
            ),
            const SizedBox(height: 16),
            InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  isExpanded: true,
                  value: _categoryId,
                  hint: const Text('Select category'),
                  items: cp.items
                      .map((c) => DropdownMenuItem<int>(
                    value: c.id,
                    child: Row(
                      children: [
                        Text(c.icon ?? '🏷️'),
                        const SizedBox(width: 8),
                        Text(c.name),
                      ],
                    ),
                  ))
                      .toList(),
                  onChanged: (v) => setState(() => _categoryId = v),
                ),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save),
              label: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
