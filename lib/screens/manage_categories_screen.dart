import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/category.dart';
import '../providers/category_provider.dart';

class ManageCategoriesScreen extends StatelessWidget {
  static const route = '/manage-categories';
  const ManageCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cp = context.watch<CategoryProvider>();
    final nameCtrl = TextEditingController();

    void addCategory() async {
      final name = await showDialog<String>(
        context: context,
        builder: (_) => _CategoryDialog(),
      );
      if (name != null && name.trim().isNotEmpty) {
        await cp.add(Category(name: name.trim(), color: '#FF6A11CB', icon: '🏷️'));
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Manage Categories')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: addCategory,
        icon: const Icon(Icons.add),
        label: const Text('Add Category'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: cp.items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final c = cp.items[i];
          return ListTile(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            tileColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            leading: CircleAvatar(child: Text(c.icon ?? '🏷️')),
            title: Text(c.name),
            subtitle: Text('ID: ${c.id}  •  Color: ${c.color ?? "-"}'),
            trailing: Wrap(
              spacing: 8,
              children: [
                IconButton(
                  tooltip: 'Edit',
                  icon: const Icon(Icons.edit),
                  onPressed: () async {
                    final newName = await showDialog<String>(
                      context: context,
                      builder: (_) => _CategoryDialog(initial: c.name),
                    );
                    if (newName != null && newName.trim().isNotEmpty) {
                      await cp.update(c.copyWith(name: newName.trim()));
                    }
                  },
                ),
                IconButton(
                  tooltip: 'Delete',
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: () async {
                    final ok = await showDialog<bool>(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Delete category?'),
                        content: const Text(
                          'If routines use this category, they will remain but without a category.',
                        ),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
                          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete')),
                        ],
                      ),
                    );
                    if (ok == true) await cp.delete(c.id!);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _CategoryDialog extends StatefulWidget {
  final String? initial;
  const _CategoryDialog({this.initial});

  @override
  State<_CategoryDialog> createState() => _CategoryDialogState();
}

class _CategoryDialogState extends State<_CategoryDialog> {
  final _formKey = GlobalKey<FormState>();
  final _ctrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _ctrl.text = widget.initial ?? '';
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.initial == null ? 'Add Category' : 'Edit Category'),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _ctrl,
          decoration: const InputDecoration(
            labelText: 'Category name',
            border: OutlineInputBorder(),
          ),
          validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.pop(context, _ctrl.text.trim());
            }
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
