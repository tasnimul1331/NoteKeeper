import 'package:flutter/material.dart';
import '../model/data_provider.dart';
import 'package:provider/provider.dart';
import '../model/notes_model.dart';
import 'add_notes.dart';

class NotesList extends StatelessWidget {
  const NotesList({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final dataprovider = Provider.of<DataProvider>(context);

    return ListView.builder(
      itemCount: dataprovider.notes.length,
      itemBuilder: (context, index) => Card(
        color: Colors.white,
        elevation: 2.0,
        child: ListTile(
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              builder: (context) => AddNotes(
                noteText: dataprovider.notes[index].title,
                priority: dataprovider.notes[index].priority,
              ),
            );
            // Edit note functionality can be added here
          },
          leading: CircleAvatar(
            backgroundColor: dataprovider.notes[index].priority == Priority.high
                ? Colors.red
                : dataprovider.notes[index].priority == Priority.medium
                ? Colors.orange
                : Colors.green,
            child: Icon(Icons.keyboard_arrow_right),
          ),
          title: Text(
            dataprovider.notes[index].title,
            style: TextStyle(color: cs.onPrimaryContainer),
          ),
          trailing: IconButton(
            icon: Icon(Icons.delete, color: cs.error),
            onPressed: () {
              dataprovider.removeNote(index);
            },
          ),
        ),
      ),
    );
  }
}
