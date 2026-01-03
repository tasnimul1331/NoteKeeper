import 'package:flutter/material.dart';
import 'notes_model.dart';

class DataProvider extends ChangeNotifier {
  final List<NotesModel> _notes = [NotesModel(title: 'First Note')];

  List<NotesModel> get notes => _notes;

  void addNote(String title, Priority priority) {
    _notes.add(NotesModel(title: title, priority: priority));
    notifyListeners();
  }

  bool exists(String title) {
    return _notes.any((n) => n.title == title);
  }

  void updateNoteAt(int index, String title, Priority priority) {
    if (index < 0 || index >= _notes.length) return;

    _notes[index].title = title;
    _notes[index].priority = priority;
    notifyListeners();
  }

  void removeNote(int index) {
    _notes.removeAt(index);
    notifyListeners();
  }

  void sortHighToLow() {
    _notes.sort((a, b) => b.priority.index.compareTo(a.priority.index));
    notifyListeners();
  }

  void sortLowToHigh() {
    _notes.sort((a, b) => a.priority.index.compareTo(b.priority.index));
    notifyListeners();
  }
}
