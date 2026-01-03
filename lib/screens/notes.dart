import 'package:flutter/material.dart';
import 'add_notes.dart';
import 'nots_list.dart';
import 'package:provider/provider.dart';
import '../model/data_provider.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notes'),
        backgroundColor: cs.primary,
        foregroundColor: cs.onPrimary,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'high') {
                context.read<DataProvider>().sortHighToLow();
              } else {
                context.read<DataProvider>().sortLowToHigh();
              }
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'high', child: Text('High → Low')),
              const PopupMenuItem(value: 'low', child: Text('Low → High')),
            ],
          ),
        ],
      ),
      backgroundColor: cs.background,
      body: Center(child: NotesList()),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (context) => AddNotes(),
          );
        },
        backgroundColor: cs.secondary,
        child: Icon(Icons.add, color: cs.onSecondary),
      ),
    );
  }
}
