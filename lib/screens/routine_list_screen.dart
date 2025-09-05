import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/routine_provider.dart';
import '../providers/category_provider.dart';
import 'edit_routine_screen.dart';
import 'manage_categories_screen.dart';

class RoutineListScreen extends StatelessWidget {
  const RoutineListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rp = context.watch<RoutineProvider>();
    final cp = context.watch<CategoryProvider>();
    final timeFmt = DateFormat('EEE, MMM d • h:mm a');

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Routines'),
        actions: [
          IconButton(
            tooltip: 'Manage categories',
            onPressed: () => Navigator.pushNamed(context, ManageCategoriesScreen.route),
            icon: const Icon(Icons.category_outlined),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, EditRoutineScreen.route),
        icon: const Icon(Icons.add),
        label: const Text('Add Routine'),
      ),
      body: rp.items.isEmpty
          ? const Center(child: Text('No routines yet. Tap + to add one.'))
          : ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: rp.items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final r = rp.items[i];
          final cat = cp.byId(r.categoryId);
          return Dismissible(
            key: ValueKey(r.id),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              color: Colors.redAccent,
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (_) => rp.delete(r.id!),
            child: ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              tileColor: Theme.of(context).colorScheme.surfaceContainerHighest,
              title: Text(r.title, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text('${timeFmt.format(r.time)}'
                  '${cat != null ? '  •  ${cat.name}' : ''}'),
              leading: CircleAvatar(
                child: Text(cat?.icon ?? '⏰'),
              ),
              onTap: () => Navigator.pushNamed(
                context,
                EditRoutineScreen.route,
                arguments: r,
              ),
            ),
          );
        },
      ),
    );
  }
}
