import 'dart:math';

import 'package:flutter/material.dart';
import '../model/data_provider.dart';
import 'package:provider/provider.dart';
import '../model/notes_model.dart';

class AddNotes extends StatefulWidget {
  const AddNotes({super.key, this.noteText, this.priority});
  final String? noteText;
  final Priority? priority;
  @override
  State<AddNotes> createState() => _AddNotesState();
}

class _AddNotesState extends State<AddNotes> {
  final TextEditingController _controller = TextEditingController();
  late Priority selectedPriority = Priority.medium;
  @override
  void initState() {
    super.initState();

    // ✅ now widget is available
    selectedPriority = widget.priority ?? Priority.medium;

    if (widget.noteText != null) {
      _controller.text = widget.noteText!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final dataprovider = Provider.of<DataProvider>(context);
    final cs = Theme.of(context).colorScheme;
    final index = widget.noteText != null
        ? dataprovider.notes.indexWhere((n) => n.title == widget.noteText)
        : -1;

    return Container(
      padding: EdgeInsets.only(
        top: 20,
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 50,
      ),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            textAlign: TextAlign.center,
            'Add Note',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: cs.onBackground,
            ),
          ),
          const SizedBox(height: 10),
          DropdownButton<Priority>(
            isExpanded: true,
            value: selectedPriority,
            items: Priority.values.map((p) {
              return DropdownMenuItem(
                value: p,
                child: Text(p.name.toUpperCase()),
              );
            }).toList(),
            onChanged: (p) {
              setState(() {
                selectedPriority = p!;
              });
            },
          ),
          const SizedBox(height: 10),

          TextField(
            controller: _controller,
            decoration: InputDecoration(
              hintText: 'Enter your note here',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: cs.primary),
              ),
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: cs.primary,
              foregroundColor: cs.onPrimary,
            ),
            onPressed: () {
              final text = _controller.text.trim();
              if (text.isEmpty) return;

              if (widget.noteText != null && index != -1) {
                // ✅ UPDATE MODE
                Provider.of<DataProvider>(
                  context,
                  listen: false,
                ).updateNoteAt(index, text, selectedPriority);
              } else {
                // ✅ ADD MODE
                if (!dataprovider.exists(text)) {
                  Provider.of<DataProvider>(
                    context,
                    listen: false,
                  ).addNote(text, selectedPriority);
                }
              }

              Navigator.pop(context);
            },

            child: Text(index == -1 ? 'Add Note' : 'Update Note'),
          ),
        ],
      ),
    );
  }
}
